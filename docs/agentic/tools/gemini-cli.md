# Gemini CLI: build a Hello World implementation

This guide shows how to use Gemini CLI (the command-line agent from Google,
`gemini`) to build one Hello World implementation with the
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
Google documents these ways to install the tool:

```sh
# Run without installing (needs Node.js)
npx @google/gemini-cli

# Install with npm
npm install -g @google/gemini-cli

# Homebrew (macOS and Linux)
brew install gemini-cli

# MacPorts (macOS)
sudo port install gemini-cli
```

Start it from a project folder:

```sh
gemini
```

The repository is open source under the Apache License 2.0.

**Check the sign-in options first.** The sign-in situation changed in 2026,
and the pages that Google publishes do not agree in every detail:

- The repository README says that free individual access and the Google AI
  Pro and Ultra plans moved to a different product, Antigravity CLI, on 18 June
  2026. It names the audience of Gemini CLI as organizations with Gemini Code
  Assist Standard or Enterprise, or Code Assist for GitHub on Google Cloud,
  plus older paid API or Vertex AI keys.
- The documentation site also says that Gemini CLI was replaced by Antigravity
  CLI on 18 June 2026 for unpaid-tier and Google One users. Its authentication
  page still lists a personal Google account among the sign-in methods.

The documented sign-in methods are:

| Method | How |
|---|---|
| Sign in with Google | Choose it when the tool starts. A paid Code Assist license needs `GOOGLE_CLOUD_PROJECT` set first |
| Gemini API key | Set `GEMINI_API_KEY` in your shell |
| Vertex AI | Three options: Application Default Credentials, a service account JSON key, or a Google Cloud API key in `GOOGLE_API_KEY`. With any of them, set `GOOGLE_CLOUD_PROJECT` and `GOOGLE_CLOUD_LOCATION` |

Use `/auth` inside a session to change the method. Treat an API key as a
secret: do not paste it into a prompt or put it in a file of the repository.
Read the current [authentication page](https://www.geminicli.com/docs/get-started/authentication)
before you plan a trial.

## Where the instruction file goes
Gemini CLI reads `GEMINI.md`. By default it loads files in this order:

1. The global file `~/.gemini/GEMINI.md`, for all projects.
2. `GEMINI.md` files from the current folder up to the project root (the
   folder that has `.git`).
3. `GEMINI.md` files in subfolders, except what `.gitignore` or `.geminiignore`
   skips.

Gemini CLI joins all the files it finds. A setting changes the file names. To
make it read `AGENTS.md` too, put this in `.gemini/settings.json` or
`~/.gemini/settings.json`:

```json
{
  "context": {
    "fileName": ["AGENTS.md", "GEMINI.md"]
  }
}
```

A minimal `GEMINI.md` for this repository:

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

Useful commands inside a session: `/init` analyzes the folder and writes a
`GEMINI.md` (read it before you keep it), `/memory show` prints the
combined instructions that are loaded, and `/memory refresh` loads the files
again after you edit them.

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

**Interactive.** Start `gemini` in the worktree. Type `/plan` to switch to
Plan Mode, which is read-only, then paste the first prompt
([plan](../../../agentic/prompts/01-plan.md)) with its placeholders replaced.
Read the plan and approve it. Leave Plan Mode, then paste the
[implement](../../../agentic/prompts/02-implement.md) prompt once per task. In
the default approval mode the tool asks before it runs a tool. In
`auto_edit` mode it approves edit tools by itself.

**Non-interactive.** The `-p` flag runs one prompt and exits:

```sh
gemini -p "$(cat ~/prompts/01-plan-python-cli.md)"
gemini -p "$(cat ~/prompts/02-implement-python-cli.md)" --approval-mode auto_edit
```

`--output-format json` returns one JSON object with the response and
statistics. `--output-format stream-json` returns one JSON event per line.
Headless mode also starts when the tool runs without a terminal, and it
can pipe a prompt in: `echo "Explain this code" | gemini`. The pages read for
this guide do not say how headless mode treats a tool call that needs approval
and that `auto_edit` does not cover, such as running a script. Check that on
a throwaway worktree before you rely on it. The `--yolo` flag approves every
action. Use it only in a worktree you can delete.

The exit codes are 0 for success, 1 for a general or API error, 42 for an
input error and 53 when the turn limit is exceeded.

The gate stays with you. Read each result before you start the next prompt.

## Verify
The check is `scripts/verify-all.sh python/cli`. Use the
[verify prompt](../../../agentic/prompts/03-verify.md): the agent runs the
script and shows the complete output. Read the raw output yourself. Do not
accept a summary.

Or run the script yourself in the worktree:

```sh
scripts/verify-all.sh python/cli
```

## Review the diff
The documentation lists no built-in review command. The `/setup-github` command
sets up GitHub Actions that review pull requests with Gemini, which is a
different job from reviewing a local diff. To review locally:

1. Open a fresh session: `gemini` in a new terminal. Do not reuse the
   session that wrote the code.
2. Type `/plan` so the reviewer starts in read-only mode.
3. Paste the [review prompt](../../../agentic/prompts/04-review.md) with the
   branch name and the spec path.

The fresh session follows [the agent roles page](../agents.md): a reviewer that
did not write the code does not share its assumptions. Also read the diff
yourself:

```sh
git diff origin/develop...
```

## Limits and costs
Google publishes the limits and billing on one page,
[Gemini CLI: Quotas and pricing](https://www.geminicli.com/docs/resources/quota-and-pricing).
This guide gives no numbers, because they change. The page names these kinds
of limit and billing:

- daily request caps per user, which depend on the sign-in method and the
  subscription
- per-minute request limits, with availability that can drop when demand is high
- model restrictions on some tiers, for example an unpaid API key
- fixed-price subscriptions, for personal accounts and for organization accounts
- pay-as-you-go billing through Vertex AI or a paid API key, by model and token use

In a session, `/stats model` shows current token use and limits. Read the
sign-in notice above before you pick a tier.

## Status of this guide
Checked on 2026-11-24 on the repository's development machine (macOS Intel).

| Step | Status |
|---|---|
| Read the install, sign-in, `GEMINI.md`, headless, commands, configuration and quota pages | Done |
| Install `gemini` | Not tested: the tool is not installed on this machine |
| Sign in | Not tested: needs a Google account with a supported plan, or an API key |
| Run the plan and implement prompts, interactive and with `-p` | Not tested: needs the tool and an account |
| Review in a fresh session | Not tested: needs the tool and an account |
| `scripts/verify-all.sh python/cli` | Not tested with this tool. The script is the same for every tool. |

A later trial with an account may change this table. The commands above come
from Google's documentation, not from a run.

## Sources
All pages were read on 2026-11-24, except the authentication page, which was read again on 2026-12-07 for the Vertex AI row.

| Claim | Source |
|---|---|
| Install commands, `gemini` start, three sign-in methods, `-p`, Apache License 2.0, the 18 June 2026 notice and the audience | Google, Gemini CLI repository: <https://github.com/google-gemini/gemini-cli> |
| Sign-in methods, headless authentication, the replacement notice | Google, Gemini CLI authentication: <https://www.geminicli.com/docs/get-started/authentication> |
| `GEMINI.md` load order, `/memory` commands, `context.fileName` | Google, GEMINI.md files: <https://google-gemini.github.io/gemini-cli/docs/cli/gemini-md.html> |
| `-p`, `--prompt`, standard input, `--yolo`, `--approval-mode auto_edit` | Google, Headless mode: <https://google-gemini.github.io/gemini-cli/docs/cli/headless.html> |
| Headless trigger without a terminal, output formats, exit codes | Google, Headless mode: <https://www.geminicli.com/docs/cli/headless> |
| Slash commands (`/init`, `/plan`, `/memory`, `/auth`, `/stats`, `/setup-github`) and that no review command is listed | Google, Commands: <https://www.geminicli.com/docs/reference/commands> |
| Approval modes `default`, `auto_edit`, `plan`, `yolo` | Google, Configuration: <https://www.geminicli.com/docs/reference/configuration> |
| Kinds of limit and billing | Google, Quotas and pricing: <https://www.geminicli.com/docs/resources/quota-and-pricing> |
