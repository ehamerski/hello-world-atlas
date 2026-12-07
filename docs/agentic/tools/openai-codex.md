# OpenAI Codex: build a Hello World implementation

This guide shows how to use OpenAI Codex (the command-line agent, `codex`) to
build one Hello World implementation with the [agentic method](../method.md).
The example is `python/cli`. The spec and the four prompts come from the
[`agentic/`](../../../agentic/README.md) folder and work unchanged.

- [Install and sign in](#install-and-sign-in)
- [Where the instruction file goes](#where-the-instruction-file-goes)
- [Run the Hello World spec](#run-the-hello-world-spec)
- [Verify](#verify)
- [Review the diff](#review-the-diff)
- [Limits and costs](#limits-and-costs)
- [Status of this guide](#status-of-this-guide)
- [Sources](#sources)

## Install and sign in
OpenAI documents three commands to install the command-line tool, and a Windows installer:

```sh
# macOS and Linux
curl -fsSL https://chatgpt.com/codex/install.sh | sh

# Any system with Node.js
npm install -g @openai/codex

# Homebrew
brew install --cask codex
```

Windows has its own PowerShell installer; see the README in the
[openai/codex repository](https://github.com/openai/codex). The repository
uses the Apache-2.0 license.

Start the tool from a project folder:

```sh
codex
```

The first run asks you to sign in. OpenAI recommends "Sign in with ChatGPT"
for the Plus, Pro, Business, education and enterprise plans. An API key also works
but needs extra setup, which the [authentication page](https://developers.openai.com/codex/auth)
describes. Do not paste a key or a token into a prompt or into a file of the
repository.

## Where the instruction file goes
Codex reads `AGENTS.md`. The pages read for this guide name no other instruction file.

| Where | Files, in the order Codex checks them |
|---|---|
| Global: `~/.codex` (or the folder in `CODEX_HOME`) | `AGENTS.override.md`, otherwise `AGENTS.md`; the first non-empty file is used |
| Project: from the project root (usually the Git root) down to the current folder | In each folder, `AGENTS.override.md`, then `AGENTS.md`, then the names in `project_doc_fallback_filenames`; at most one file per folder |

Codex joins the files from the root downward. Files closer to the current
folder come later and override earlier guidance. The combined size has a cap,
`project_doc_max_bytes`, which is 32 KiB by default. Keep the file short.

A minimal `AGENTS.md` for this repository:

```markdown
# Instructions for agents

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

To check what Codex loaded, ask it. OpenAI documents this command:

```sh
codex --ask-for-approval never "Summarize the current instructions."
```

Inside a session, `/init` asks Codex to write an `AGENTS.md` for you. Read what
it writes before you keep it.

## Run the Hello World spec
Work in a separate Git worktree, so the agent cannot change your branch:

```sh
git worktree add ../hello-python-cli -b feat/python-cli-agent origin/develop
cd ../hello-python-cli
```

A new worktree has no installed dependencies. The agent runs the install step
there. Then copy the [spec template](../../../agentic/spec-template.md) to a
file outside the repository, for example `~/specs/python-cli.md`, and fill in
the language (`python`), the category (`cli`) and the other fields.

**Interactive.** Start `codex` in the worktree. Paste the first prompt
([plan](../../../agentic/prompts/01-plan.md)) with its placeholders replaced.
Read the plan and approve it. Then paste the
[implement](../../../agentic/prompts/02-implement.md) prompt once per task.
Use `/permissions` to choose what Codex may do without asking. OpenAI states
that a Git folder starts with the "Auto" preset: Codex edits files in the
workspace and asks before it goes beyond that.

You can also pass a prompt on the command line to start a session with it:

```sh
codex "$(cat ~/prompts/01-plan-python-cli.md)"
```

**Non-interactive.** `codex exec` runs one prompt and exits:

```sh
codex exec "$(cat ~/prompts/01-plan-python-cli.md)"
codex exec --sandbox workspace-write "$(cat ~/prompts/02-implement-python-cli.md)"
```

By default `codex exec` runs in a read-only sandbox, which suits the plan
prompt. The implement prompt needs `--sandbox workspace-write` so that it can
write files. Network access is off by default in that mode. Use
`--sandbox danger-full-access` only in a controlled environment. The final
message goes to standard output and progress goes to standard error.
`codex exec` reuses the saved sign-in. Do not set `CODEX_API_KEY` for a whole
job that runs repository code.

The gate stays with you. Read each result before you start the next prompt.

## Verify
The check is `scripts/verify-all.sh python/cli`. Use the
[verify prompt](../../../agentic/prompts/03-verify.md): the agent runs the
script and shows the complete output. Read the raw output yourself. Do not
accept a summary.

```sh
codex exec --sandbox workspace-write "$(cat ~/prompts/03-verify-python-cli.md)"
```

Or run the script yourself in the worktree:

```sh
scripts/verify-all.sh python/cli
```

## Review the diff
Codex has a review feature. In a session, type `/review`. OpenAI says Codex
then "starts a dedicated reviewer that reads the selected diff and reports
prioritized, actionable findings without changing your working tree." The
presets are:

- review against a base branch (use `origin/develop`)
- review uncommitted changes
- review a commit
- custom review instructions (paste the [review prompt](../../../agentic/prompts/04-review.md))

Run the review in a fresh session, as [the agent roles page](../agents.md)
advises, so the reviewer does not share the author's assumptions. Also read the
diff yourself:

```sh
git diff origin/develop...
```

## Limits and costs
OpenAI publishes the plans and limits on its pricing page. This guide gives
no numbers, because they change. The page names these kinds of limit:

- an included usage allowance per plan, shared by local messages and cloud tasks
- time-window limits that reset on a schedule, and weekly limits on some plans
- consumption that depends on the model, the task size and the tools used
- faster modes that use the allowance faster
- credits or usage-based billing to go beyond the included limits
- separate billing for sessions that use an API key

Plans that include Codex are Free, Go, Plus, Pro, Business, education and
enterprise, plus an API-key option. See the
[pricing page](https://learn.chatgpt.com/docs/pricing) for the current terms.

## Status of this guide
Checked on 2026-11-24 on the repository's development machine (macOS Intel).

| Step | Status |
|---|---|
| Read the install, sign-in, `AGENTS.md`, `codex exec`, `/review` and limits pages | Done |
| Install `codex` | Not tested: the tool is not installed on this machine |
| Sign in | Not tested: needs an OpenAI account (a ChatGPT plan or an API key) |
| Run the plan and implement prompts, interactive and with `codex exec` | Not tested: needs the tool and an account |
| Run `/review` | Not tested: needs the tool and an account |
| `scripts/verify-all.sh python/cli` | Not tested with this tool. The script is the same for every tool. |

A later trial with an account may change this table. The commands above come
from OpenAI's documentation, not from a run.

## Sources
All pages were read on 2026-11-24.

| Claim | Source |
|---|---|
| Install commands, `codex` start, sign in with ChatGPT, API key option, Apache-2.0 license | OpenAI, Codex repository: <https://github.com/openai/codex> |
| First run, sign-in, `/init`, `/status`, `/permissions`, `/review`, link to `codex exec` | OpenAI, Codex CLI: <https://learn.chatgpt.com/docs/codex/cli> |
| `AGENTS.md` and `AGENTS.override.md` places, order, merge, 32 KiB cap, command to show loaded instructions | OpenAI, AGENTS.md: <https://learn.chatgpt.com/docs/agent-configuration/agents-md> |
| `codex exec`: read-only default, `--sandbox workspace-write`, saved sign-in, `CODEX_API_KEY`, output streams | OpenAI, Non-interactive mode: <https://learn.chatgpt.com/docs/non-interactive-mode> |
| Sandbox modes, approval policies, "Auto" preset in Git folders, network off by default | OpenAI, Agent approvals and security: <https://learn.chatgpt.com/docs/agent-approvals-security> |
| `/review` presets and that it does not change the working tree | OpenAI, Code review: <https://learn.chatgpt.com/docs/code-review?surface=cli> |
| Plans that include Codex and the kinds of limit | OpenAI, Pricing: <https://learn.chatgpt.com/docs/pricing> |
