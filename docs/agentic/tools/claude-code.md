# Claude Code: build a Hello World implementation

This guide shows how to use Claude Code (Anthropic's coding agent, started
with `claude`) to build one Hello World implementation with the
[agentic method](../method.md). The example is `python/cli`. The spec and the
four prompts come from the [`agentic/`](../../../agentic/README.md) folder and
work unchanged.

- [Install and sign in](#install-and-sign-in)
- [Where the instruction file goes](#where-the-instruction-file-goes)
- [Run the Hello World spec](#run-the-hello-world-spec)
- [Verify](#verify)
- [Review the diff](#review-the-diff)
- [Limits and costs](#limits-and-costs)
- [Status of this guide](#status-of-this-guide)
- [Sources](#sources)

## Install and sign in
Anthropic recommends the native installer. On macOS, Linux and WSL:

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

Homebrew also works on macOS, and PowerShell and winget installers exist for
Windows. See the
[setup page](https://code.claude.com/docs/en/setup) for each.

```sh
brew install --cask claude-code
```

Open a new terminal and check the install:

```sh
claude --version
claude doctor
```

`claude doctor` prints read-only diagnostics of the install and the settings.

To sign in, run `claude` in a project folder and follow the browser prompts.
Claude Code needs a Pro, Max, Ultra, Team, Enterprise or Console account. The
free claude.ai plan does not include it. Anthropic also documents use through
Amazon Bedrock, Google Cloud's Agent Platform and Microsoft Foundry. Do not
paste a key or a token into a prompt or into a file of the repository.

## Where the instruction file goes
Claude Code reads `CLAUDE.md`. For a project, put it at `./CLAUDE.md` or
`./.claude/CLAUDE.md`. Other places exist:

| Where | File | Use |
|---|---|---|
| Project | `./CLAUDE.md` or `./.claude/CLAUDE.md` | Rules shared with the team through Git |
| Local | `./CLAUDE.local.md` | Your own notes for the project; add it to `.gitignore` |
| User | `~/.claude/CLAUDE.md` | Your preferences for every project |
| Scoped rules | `.claude/rules/` | Rules for part of the code |

Claude Code loads the files in the working folder and in the folders above it
at the start of a session. Files in subfolders load when Claude works there.
Anthropic states that Claude treats `CLAUDE.md` as context and not as enforced
configuration. A rule that must always hold belongs in a permission rule or a
hook. Anthropic suggests keeping each file under 200 lines.

Claude Code can also read `AGENTS.md`, but by default only when no `CLAUDE.md`
exists in the working folder or above it. If a project has both, put
`@AGENTS.md` at the top of `CLAUDE.md` to import it. This repository has its
own `CLAUDE.md`, so it is read first.

A minimal `CLAUDE.md` for this repository:

```markdown
# Instructions for Claude Code

This repository holds Hello World programs. Each one lives in
`languages/<language>/<category>/`.

- Start every new implementation from `docs/templates/impl/`.
- Scripts are POSIX `sh`, start with `set -eu` and follow the script contract
  in `CONTRIBUTING.md`.
- Check an implementation with `scripts/verify-all.sh <language>/<category>`.
- Done means `run.sh --verify` exits on its own and prints `Hello, World!`.
- Do not state a fact (year, designer, command) without a source you read.
- Work only on your own branch. Do not merge and do not push.
```

Inside a session, `/init` asks Claude to write a starting `CLAUDE.md`. If one
exists, it suggests changes and does not overwrite it. Read what it writes
before you keep it.

## Run the Hello World spec
Work in a separate Git worktree, so the agent cannot change your branch:

```sh
git worktree add ../hello-python-cli -b feat/python-cli-agent origin/develop
cd ../hello-python-cli
```

Claude Code can also create a worktree itself (`claude --worktree <name>`).
That form makes the branch `worktree-<name>` under `.claude/worktrees/`. This
guide uses the plain Git command, so the branch name is yours. A new worktree
has no installed dependencies. The agent runs the install step there.

Copy the [spec template](../../../agentic/spec-template.md) to a file outside
the repository, for example `~/specs/python-cli.md`, and fill in the language
(`python`), the category (`cli`) and the other fields.

**Interactive.** Start `claude` in the worktree. To plan without any edit, start
in plan mode, or press `Shift+Tab` in a session until the status bar shows
plan mode:

```sh
claude --permission-mode plan
```

Paste the first prompt ([plan](../../../agentic/prompts/01-plan.md)) with its
placeholders replaced. In plan mode, Claude can read files and run commands to
explore, then writes a plan, and edits stay blocked until you approve. Read the
plan before you approve it. Then leave plan mode and paste the
[implement](../../../agentic/prompts/02-implement.md) prompt once per task.

**Non-interactive.** `claude -p` runs one prompt and exits. It exits with code 0
on success. `--allowedTools` lists the tools that run without a prompt, and
`--permission-mode dontAsk` denies every call that is not allowed. The
plan prompt needs only read tools:

```sh
claude -p "$(cat ~/prompts/01-plan-python-cli.md)" \
  --permission-mode dontAsk \
  --allowedTools "Read" "Glob" "Grep"
```

The implement prompt needs to write files and run the scripts of the new
folder. This list is the one used in the trial described in
[Status of this guide](#status-of-this-guide):

```sh
claude -p "$(cat ~/prompts/02-implement-python-cli.md)" \
  --add-dir ~/specs \
  --permission-mode dontAsk \
  --max-budget-usd 3 \
  --allowedTools "Read" "Write" "Edit" "Glob" "Grep" \
    "Bash(ls *)" "Bash(cat *)" "Bash(cp *)" "Bash(mkdir *)" "Bash(chmod *)" \
    "Bash(grep *)" "Bash(sh -n *)" "Bash(./install.sh*)" "Bash(./run.sh*)" \
    "Bash(git add *)" "Bash(git commit *)" "Bash(git status*)" \
    "Bash(git diff*)" "Bash(git log*)"
```

`--add-dir` lets Claude read the spec folder outside the repository. The
`Bash(...)` entries use Anthropic's permission rule syntax: the space before
`*` matters. The list leaves out `git push`, so the agent cannot push.
Anything not on the list is denied and shows up in the `permission_denials`
field of `--output-format json`. If the agent needs something else, read the
denial and decide yourself.

A run that cannot ask questions can stop early on a denied step. Add the
tool to the list only when you have read why it is needed.

The gate stays with you. Read each result before you start the next prompt.

## Verify
The check is `scripts/verify-all.sh python/cli`. Use the
[verify prompt](../../../agentic/prompts/03-verify.md): the agent runs the
script and shows the complete output. Read the raw output yourself. Do not
accept a summary.

The script starts the program, so run it yourself in the worktree, or add
`Bash(scripts/verify-all.sh *)` to the allowed tools for the verify prompt:

```sh
scripts/verify-all.sh python/cli
```

Run one verification at a time. A passing run ends with a line like
`1 passed, 0 failed`.

## Review the diff
Claude Code has a review command. In a session, type `/code-review`
(`/review` is an alias). Anthropic says it reviews the changes on your branch
in a fresh subagent with its own context, and that it reports findings and does
not edit files unless you add `--fix`. A target can be a branch range:

```text
/code-review origin/develop...feat/python-cli-agent
```

The review follows your `CLAUDE.md`. In a `-p` run, it waits for the review and
prints the findings in the response.

Anthropic also describes a review against a spec file, which fits this method.
Ask for it in a new session and name the spec:

```text
Use a subagent to review the diff of the branch against ~/specs/python-cli.md.
Check that every requirement is met. Report gaps that affect correctness and
skip style.
```

Or paste the [review prompt](../../../agentic/prompts/04-review.md) in a fresh
session, so the reviewer does not share the author's assumptions, as
[the agent roles page](../agents.md) advises. A reviewer role can be a file in
`.claude/agents/` with read-only tools; the roles page shows one. Also read the
diff yourself:

```sh
git diff origin/develop...
```

## Limits and costs
Anthropic publishes the plans on its [pricing page](https://claude.com/pricing)
and describes cost tracking on its [costs page](https://code.claude.com/docs/en/costs.md).
This guide gives no numbers, because they change. The pages name these kinds of
limit and cost:

- an allowance per seat on subscription plans, with a session window that
  resets on a schedule and a weekly window
- usage credits, to go beyond the plan allowance, with spend limits
- billing per token for Console and cloud provider accounts
- consumption that grows with the size of the context, the model and the
  effort level, and with subagents, which send their own requests
- rate limits per organization for API use

To see usage, run `/usage` in a session. With `--output-format json`, a
`claude -p` run also reports its estimated cost. `--max-budget-usd` caps the
spend of one run. Anthropic calls these figures estimates that can differ from
the bill.

## Status of this guide
Checked on 2026-11-24 on the repository's development machine (macOS Intel),
with Claude Code 2.1.314. The machine already had Claude Code installed and
signed in, so the install and sign-in steps were not repeated.

| Step | Status |
|---|---|
| Read the setup, memory, headless, best-practices, worktrees, `/code-review`, permission-modes and costs pages | Done |
| `claude --version` | Tried: printed `2.1.314 (Claude Code)` |
| Install with the native installer or Homebrew | Not tested: Claude Code was already installed |
| Sign in | Not tested: the machine was already signed in. This guide did not log in |
| Implement prompt with `claude -p`, using the allowed-tools list above | Tried, passed (see below) |
| `scripts/verify-all.sh python/cli` on the result | Tried, passed (see below) |
| Plan prompt in plan mode or with `claude -p` | Not tested |
| Verify prompt through the agent | Not tested. The script was run by hand |
| `/code-review` | Not tested: it would use the account's allowance for a review the trial did not need |
| `claude --permission-mode plan`, `/init`, `claude --worktree` | Not tested; the commands come from the documentation |

**The trial.** A scratch Git worktree outside the repository was created from
`origin/develop` with `git worktree add --detach`. The folder
`languages/python/cli` was removed there and the removal was committed. The
implement prompt then ran once through `claude -p` with the flags shown above, a
filled-in spec and a one-task plan. The run ended with exit code 0 after 36
turns and about 2 minutes 40 seconds, inside the budget cap. Claude Code made one
commit that added `hello.py`, `install.sh`, `run.sh` and `README.md`. No
template placeholder was left. `scripts/verify-all.sh python/cli` was then run
once in that worktree. It exited with status 0 and printed `1 passed, 0 failed,
0 skipped on macos-intel`. The scratch worktree was removed afterwards.

Three findings from the trial:

- `--permission-mode dontAsk` denied nine calls, among them the agent's own
  attempt to run `scripts/verify-all.sh`, three web lookups of the Homebrew and
  Debian pages, and some `cd` and `;` command chains. The agent worked around
  the denials. It left out the facts it could not read and said so, which is
  what the implement prompt asks for. Check the output for such omissions.
- The agent's own check ran `run.sh --verify` in the new folder, which the
  allowed list covers. It is not the same as `scripts/verify-all.sh`, so the
  verify step remains yours.
- With no standard input attached, `claude -p` printed a warning that it
  received no stdin data after 3 seconds and went on. Redirect with
  `< /dev/null` to skip the wait.

One trial shows that the flow can work. It does not show that it always
works. A different run can differ, so read the diff each time. The content of
the generated README was not reviewed for this guide.

## Sources
All pages were read on 2026-11-24.

| Claim | Source |
|---|---|
| Install commands, `claude --version`, `claude doctor`, sign in through `claude`, accepted account types | Anthropic, Advanced setup: <https://code.claude.com/docs/en/setup> |
| `CLAUDE.md` places, scopes, loading, "context, not enforced configuration", 200-line advice, `/init`, `AGENTS.md` reading and the `@AGENTS.md` import | Anthropic, How Claude remembers your project: <https://code.claude.com/docs/en/memory> |
| `claude -p`, exit code, `--allowedTools` and rule syntax, `--permission-mode`, `--output-format json` with cost, `--add-dir` | Anthropic, Run Claude Code programmatically: <https://code.claude.com/docs/en/headless.md> |
| `--max-budget-usd` as a cap on a run | Same page, section "Background tasks at exit", which names the flag and says a run stops at its cap. The flag list itself was not read |
| Plan mode, `--permission-mode plan`, `Shift+Tab`, `dontAsk` | Anthropic, Permission modes: <https://code.claude.com/docs/en/permission-modes.md> |
| `claude --worktree`, branch `worktree-<name>`, `git worktree add` for manual worktrees, a fresh worktree has no installed dependencies | Anthropic, Run parallel sessions with worktrees: <https://code.claude.com/docs/en/worktrees> and best practices below |
| `/code-review`, `/review` alias, branch range target, fresh subagent, `--fix`, follows `CLAUDE.md`, foreground in `-p` | Anthropic, Review locally with /code-review: <https://code.claude.com/docs/en/code-review-local> |
| Review against a spec file with a subagent, a second session as reviewer, read-only reviewer subagent | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |
| Kinds of limit and cost, `/usage`, usage credits, estimates | Anthropic, Manage costs effectively: <https://code.claude.com/docs/en/costs.md> |
| Plan prices | Anthropic, Pricing (linked, not quoted): <https://claude.com/pricing> |

The trial in "Status of this guide" is this project's own experience and has
no external source.
