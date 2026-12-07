# CrewAI: a crew that creates a Hello World folder

> Part of [Agentic inputs and templates](../../README.md)

## What this is

A small [CrewAI](https://docs.crewai.com/en/introduction) program. A crew of
two agents works in order. The *Implementer* writes a Python cli Hello World
(`hello.py`, `run.sh`, `README.md`) into a scratch folder with a `write_file`
tool. The *Verifier* runs `sh run.sh --verify` there with a `run_verify`
tool. When the crew is done, `agent.py` runs the same check itself and exits
with code 0 only if the output is exactly `Hello, World!`.

An agent's report is a claim; the independent check at the end is the proof.

> **Status:** see the "Run record" section at the end for what was run.

## Prerequisites

| Tool | Version | Why it is needed |
|---|---|---|
| Python | 3.12 or 3.11 | CrewAI requires Python 3.10 or newer and below 3.14 |
| crewai[anthropic] | 1.9.3 | The framework, plus the Anthropic SDK that the `anthropic/` model prefix needs |
| An Anthropic API key | | Set as `ANTHROPIC_API_KEY` in your shell |

The pin is 1.9.3, not the newest release. Newer releases need `lancedb` 0.33 or later, and PyPI has no Intel-macOS wheel for it, so pip must compile Rust code, which failed on the development machine. Apple Silicon and Linux users may try a newer version.

## Quick start

```sh
./install.sh                          # creates .venv and installs requirements.txt (asks first)
ANTHROPIC_API_KEY=... ./run.sh        # runs the crew; replace ... with your key
```

Without the variable, `run.sh` (also with `--verify`) prints
`not run: ANTHROPIC_API_KEY is not set` and exits with code 2. Exit code 1
means the final check failed.

## Scripts explained

| Script | What it does | Why it is needed |
|---|---|---|
| `install.sh` | Creates `.venv` with Python 3.12 or 3.11 and installs `requirements.txt` | Keeps the packages out of your system Python; asks before installing |
| `run.sh` | Checks that the key is set, then runs `agent.py` | The key is read only from the environment |
| `agent.py` | The two agents, two tasks, two tools and the final check | The example itself |
| `requirements.txt` | The pinned package version | Same code every time |

## Folder structure

```text
crewai/
├── README.md          this file
├── install.sh         creates .venv and installs the pinned packages
├── run.sh             checks the key and runs agent.py
├── agent.py           agents, tasks, tools, crew, final check
└── requirements.txt   pinned version
```

## Step-by-step walkthrough

1. **Tools.** `write_file` refuses any path that leaves the scratch folder
   (it resolves `..` and symlinks first). `run_verify` runs
   `sh run.sh --verify` with a 30 second timeout.
2. **Agents.** The Implementer has only `write_file`; the Verifier has only
   `run_verify`. Neither may delegate.
3. **Tasks.** The build task creates three files. The check task calls
   `run_verify` once and reports the result; it receives the build task as
   context.
4. **Crew.** `Process.sequential` runs the tasks in order. Telemetry is turned
   off with the variables the CrewAI telemetry page documents.
5. **Final check.** After `kickoff()`, `agent.py` runs the folder's
   `run.sh --verify` itself and compares stdout with `Hello, World!`.

## Limits and safety

- The generated `run.sh` runs unsandboxed in a temporary folder. Read what a
  model wrote before you run it outside this example.
- Running the crew calls a hosted model and uses your Anthropic account. Set
  a spending limit first.
- The key is read from the environment only. This example never prints or
  writes it.
- **Known advisories.** crewai 1.9.3 is pinned on purpose (see the comment in
  `requirements.txt`). On 2026-12-07 a fresh install of these requirements
  with Python 3.11 resolved 133 packages, and `osv-scanner` reported 20
  known vulnerabilities in 7 of them, among them `chromadb` (no fixed version
  listed) and `mcp`. This example is for local learning only. Update the
  packages, or use a newer crewai, before you reuse it for anything else.
  Dependabot does not watch this folder, because the pin is frozen.

## Sources
Read on 2026-11-24 unless noted.

| Claim | Source |
|---|---|
| Python range, version 1.9.3 | <https://pypi.org/project/crewai/1.9.3/> |
| MIT license | <https://github.com/crewAIInc/crewAI/blob/main/LICENSE> |
| Crews, agents, tasks, tools | <https://docs.crewai.com/en/introduction> |
| `anthropic/` model prefix and extra, `max_tokens` | <https://docs.crewai.com/en/concepts/llms> |
| Telemetry switches | <https://docs.crewai.com/en/telemetry> |

## Run record

Run on 2026-11-24 on macOS Intel (x86_64) with Python 3.12.16, crewai 1.9.3
and `anthropic/claude-haiku-5-5`. The crew wrote `python/cli`, the program's
own check passed, and `./run.sh` printed `Hello, World!` in about 15 seconds.
Linux, Windows and Apple Silicon were not tested. Model output varies, so a
later run may need another attempt.
