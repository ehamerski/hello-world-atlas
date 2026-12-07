# LangGraph: an agent that creates a Hello World folder

> Part of [Agentic inputs and templates](../../README.md)

## What this is

A small [LangGraph](https://docs.langchain.com/oss/python/langgraph) program.
A Claude model proposes the files for a Python cli Hello World (a `run.sh` and
a `README.md`). The graph writes them into a scratch folder and runs
`sh run.sh --verify`. The folder counts as done only when that command prints
exactly `Hello, World!`. If it does not, the graph asks the model again with
the failure text, at most 2 more times.

The model only proposes text. The code decides what is written and what
counts as success.

> **Status:** run against the real model on 2026-11-24; see "Run record" at the end.
> Running it uses your Anthropic account and may cost money.

## Prerequisites

| Tool | Version used (macOS Intel) | Why it is needed |
|---|---|---|
| Python | 3.12.16 | `langchain-anthropic` 1.7.12 requires Python 3.11 or newer; `langgraph` 1.2.24 requires 3.10 or newer |
| langgraph | 1.2.24 | The graph library |
| langchain-anthropic | 1.7.12 | `ChatAnthropic`, the Claude chat model for LangChain |
| langchain-core | 1.8.4 | Message types |
| An Anthropic API key | | Set as `ANTHROPIC_API_KEY` in your shell |

`install.sh` picks Python 3.12 or 3.11 on purpose, even when a newer Python
is the default on your machine. Only 3.12 was tested.

## Quick start

```sh
./install.sh                          # creates .venv and installs requirements.txt (asks first)
ANTHROPIC_API_KEY=... ./run.sh        # runs the agent; replace ... with your key
```

Without the variable, `run.sh` (also with `--verify`) prints
`not run: ANTHROPIC_API_KEY is not set` and exits with code 2. With it, the
exit code is 0 only if the verify step passed, 1 if the agent gave up.

## Scripts explained

| Script | What it does | Why it is needed |
|---|---|---|
| `install.sh` | Creates `.venv` with Python 3.12 or 3.11 and installs `requirements.txt` | Keeps the packages out of your system Python; asks before each install |
| `run.sh` | Checks that the key is set, then runs `agent.py` (`--verify` behaves the same) | The key is read only from the environment, never from a file |
| `agent.py` | The LangGraph graph | The example itself |
| `requirements.txt` | The tested package versions | Same versions every time |

## Folder structure

```text
langgraph/
├── README.md          this file
├── install.sh         creates .venv and installs the pinned packages
├── run.sh             checks the key and runs agent.py
├── agent.py           the graph: generate, write, verify, retry
└── requirements.txt   pinned versions
```

## Step-by-step walkthrough

1. **State.** `State` is a `TypedDict` that all nodes share. A node returns
   only the keys it changes.
2. **`generate` node.** Sends a system prompt and, after a failure, the failure
   text to the model, and parses the JSON reply (`{"files": {...}}`). Bad JSON
   becomes an error that triggers a retry.
3. **`write` node.** Resolves every path and rejects any that is absolute or
   leaves the scratch folder (for example `../evil.txt`). It checks all paths
   before it writes anything.
4. **`verify` node.** Runs `sh run.sh --verify` in the scratch folder with a
   30 second timeout and checks the exit code and that stdout is exactly
   `Hello, World!`. The `ANTHROPIC_API_KEY` variable is removed from that
   program's environment.
5. **Conditional edge.** `after_verify` returns `"done"` when verify passed or
   2 retries are used, otherwise `"retry"`, which goes back to `generate`.
6. **The key.** `agent.py` checks only that the variable is set. `ChatAnthropic`
   reads the key from `ANTHROPIC_API_KEY`; the key is never printed, logged
   or written.

## Safety notes

- The generated `run.sh` is code written by a model. It runs in a scratch
  folder under your user account and is not sandboxed. Read the folder
  (`agent.py` prints its path) before you reuse the files.
- Do not put your key in a file in this repository.
- **Package versions.** `requirements.txt` pins the three packages the
  example was run with; Dependabot does not watch this folder. On 2026-12-07 a
  fresh install of these requirements with Python 3.11 resolved 43 packages,
  and `osv-scanner` reported no known vulnerabilities in them. That can change
  later, so scan again before you reuse the example.

## Why this toolchain

LangGraph is an open-source library for building agents as graphs of steps
with shared state; its documentation describes the graph API used here. It is
one of several agent frameworks; this folder shows only the smallest loop that
has a check the program runs itself.

## Sources

All read on 2026-11-24.

- LangGraph Graph API (`StateGraph`, `add_node`, `add_edge`,
  `add_conditional_edges`, `START`, `END`, `compile`, `invoke`):
  <https://docs.langchain.com/oss/python/langgraph/graph-api>
- ChatAnthropic integration (`model`, `max_tokens`, key from
  `ANTHROPIC_API_KEY`, `.text`):
  <https://docs.langchain.com/oss/python/integrations/chat/anthropic>
- Model id `claude-haiku-5-5`:
  <https://platform.claude.com/docs/en/about-claude/models/overview>
- Python requirements and versions, langgraph: <https://pypi.org/pypi/langgraph/json>
- Python requirements and versions, langchain-anthropic:
  <https://pypi.org/pypi/langchain-anthropic/json>

## Run record

Run on 2026-11-24 on macOS Intel (x86_64) with Python 3.12.16, langgraph
1.2.24 and `claude-haiku-5-5`. The graph needed one attempt, its check
passed, and `./run.sh` finished in about 9 seconds. Linux, Windows and Apple
Silicon were not tested. Model output varies, so a later run may need
another attempt.
