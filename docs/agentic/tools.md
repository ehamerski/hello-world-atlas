# Coding tools: one guide for each

The [agentic method](method.md) works with any AI coding tool. This page
lists the tools that have a guide here, says how the guides are built, and
names one more tool with a short section. It also says why Cursor has no guide. Each guide takes the same spec and
the same four prompts from the [`agentic/`](../../agentic/README.md) folder
and shows how to run them with that tool.

- [The guides](#the-guides)
- [What every guide contains](#what-every-guide-contains)
- [How a tool was chosen](#how-a-tool-was-chosen)
- [Cline: a short section](#cline-a-short-section)
- [Tools that have no guide](#tools-that-have-no-guide)
- [Sources](#sources)

## The guides
| Tool | Vendor | Where it runs | Instruction file | Guide |
|---|---|---|---|---|
| Claude Code | Anthropic | Terminal, VS Code and JetBrains, desktop app, web | `CLAUDE.md` | [Claude Code](tools/claude-code.md) |
| GitHub Copilot | GitHub | VS Code, GitHub.com (cloud agent), Copilot CLI | `.github/copilot-instructions.md`, `AGENTS.md` | [GitHub Copilot](tools/github-copilot.md) |
| OpenAI Codex | OpenAI | Terminal, IDE extension, cloud | `AGENTS.md` | [OpenAI Codex](tools/openai-codex.md) |
| Gemini CLI | Google | Terminal | `GEMINI.md` | [Gemini CLI](tools/gemini-cli.md) (read its sign-in notice first) |

The "where it runs" and "instruction file" columns repeat what the vendors'
documentation states. The
[instruction files side by side](agents.md#instruction-files-side-by-side)
table says how each tool combines several files.

## What every guide contains
Every guide has the same six sections, in the same order, so that the tools
can be compared:

1. **Install and sign in.** What to install, from the vendor's own page, and
   what account the tool needs.
2. **Where the instruction file goes.** The file name and place that the
   tool reads, with a short example for this repository.
3. **Run the Hello World spec.** The spec and the prompts from `agentic/`,
   with the tool's own commands, for the example `python/cli`.
4. **Verify.** The check is `scripts/verify-all.sh`, the same for every tool.
5. **Review the diff.** The tool's review feature, if its documentation names
   one, and a review in a fresh session.
6. **Limits and costs.** Links to the vendor's pages, not numbers. Plans and
   prices change, so the page that owns them is the right place to look.

A last section, "Status of this guide", says which steps were run on the
maintainers' machine and which were not, and why. A step that was not run is
written down as not tested.

## How a tool was chosen
A tool has a guide when its documentation is current, it had a release in the
last six months and its own pages give a dated usage figure. Three of the four
tools meet all three.

- **GitHub Copilot** has no versioned release for the product as a whole, and
  the usage figure that GitHub shows is for the Copilot CLI repository only.

## Cline: a short section
Cline is an open-source coding agent. GitHub describes it as an "autonomous
coding agent as an SDK, IDE extension, or CLI assistant". It has no full
guide, but the method works with it:

- **Instruction file.** Cline reads rules from a `.clinerules/` or
  `.cline/rules/` folder at the project root. It also detects `.cursorrules`,
  `.windsurfrules` and `AGENTS.md`. Cline's documentation says the rule
  folders work in VS Code, the desktop app and the CLI, so the `AGENTS.md` of the
  [recommended layout](agents.md#a-layout-that-works-with-every-tool) works.
- **Release.** The latest release read on 2026-11-24 was v4.1.27, published
  on 2026-11-21 (GitHub API).
- **License.** Apache-2.0, as GitHub shows for the repository.
- **Not tested.** No Cline step was run for this repository.

## Tools that have no guide
Other coding agents exist. They have no guide because the guide rule above is
not met for them or because no official page confirms what a guide would
need. The method and the prompts do not depend on a tool, so the steps in the
other guides apply: put the rules in the tool's instruction file, run the
four prompts, and let `scripts/verify-all.sh` decide.

- **Cursor.** Cursor's own pages said on 2026-12-07 that "Cursor is now Grok
  Build", and its documentation addresses forward to the Grok Build
  documentation at <https://docs.grok.com/build>. This repository has no
  guide for Cursor or for Grok Build. Neither was tested, and a reader should
  start from the vendor's current documentation.

## Sources
All pages were read on 2026-11-24, except where a row gives another date.

| Claim | Source |
|---|---|
| Cline rule folders and the other rule files it detects | Cline, Cline Rules: <https://docs.cline.bot/customization/cline-rules> |
| Cline release v4.1.27 and its date, Apache-2.0 license, description | GitHub API for the repository: <https://api.github.com/repos/cline/cline/releases/latest> and <https://api.github.com/repos/cline/cline> |
| Cursor is now Grok Build; its documentation addresses forward | Cursor, Cursor is now a part of SpaceX (the page shows the banner "Cursor is now Grok Build"), read 2026-12-07: <https://cursor.com/blog/joining-spacex>; Grok Build documentation: <https://docs.grok.com/build> |
| Where each tool runs and which instruction file it reads | The sources of each guide, linked from the table in [The guides](#the-guides) |
