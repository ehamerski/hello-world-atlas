# Skills and MCP servers

A coding agent is more useful when it has two kinds of extras: **skills**, which
teach it a procedure, and **MCP servers**, which give it tools and data. This
page explains what each one is, shows a working skill from this repository,
says where to find skills and servers, and lists the checks to run before you
trust one. It ends with a short note on the Agent2Agent (A2A) protocol, which
solves a different problem.

- [Skills, MCP and A2A in one table](#skills-mcp-and-a2a-in-one-table)
- [Write a skill](#write-a-skill)
- [The example skill](#the-example-skill)
- [Use an MCP server](#use-an-mcp-server)
- [Find skills and servers](#find-skills-and-servers)
- [Judge a skill or a server before you use it](#judge-a-skill-or-a-server-before-you-use-it)
- [A2A: agents that talk to agents](#a2a-agents-that-talk-to-agents)
- [Sources](#sources)

## Skills, MCP and A2A in one table
| | Skill | MCP server | A2A agent |
|---|---|---|---|
| What it gives the agent | A procedure: instructions, and optionally scripts and reference files | Tools, data (resources) and prompt templates, called through a protocol | Another agent that does a task and returns the result |
| Form | A folder with a `SKILL.md` file | A program (local process or remote service) that speaks JSON-RPC 2.0 | A remote agent that publishes an Agent Card |
| Who runs the work | The agent itself, following the text | The server | The other agent |
| Use it when | A procedure repeats and the model needs your rules | The agent needs something it cannot reach, such as an issue tracker or a database | You want a separate agent, possibly built by someone else, to take a task |

For this repository the split is simple. The *how to build a Hello World here*
procedure is a skill. A server is useful only if the task needs something
outside the repository, such as a documentation search. The
[agentic method](method.md) needs neither; both are optional helpers.

## Write a skill
A skill is a folder. The `SKILL.md` file inside has YAML frontmatter and a
Markdown body. Agent Skills is an open format that Anthropic first developed;
the Claude Code, GitHub Copilot and Gemini CLI documents describe
their skills as following it, and Codex uses the same `SKILL.md` layout.

```text
new-hello-world/
├── SKILL.md       required: frontmatter and instructions
├── scripts/       optional: code the agent can run
├── references/    optional: longer notes, loaded when needed
└── assets/        optional: templates and other files
```

**Frontmatter.** The open format requires two fields:

| Field | Rule in the open format |
|---|---|
| `name` | 1 to 64 characters; lowercase letters, digits and hyphens; no leading, trailing or double hyphen; must match the folder name |
| `description` | 1 to 1024 characters; say what the skill does *and* when to use it |

`license`, `compatibility`, `metadata` and `allowed-tools` are optional.
The format marks `allowed-tools` as experimental. Claude Code adds more
fields, such as `disable-model-invocation` for steps with side effects, and
ignores a field it does not know. Tools that import skills may reject extra fields,
so keep to the open fields when you want a skill to work everywhere.

**Write the description for the model.** The agent reads the name and the
description of every skill at the start and loads the rest only when the task
matches. A vague description such as "Helps with files" never matches. Name the
task and the words a user would type. Claude Code shows angle brackets in a
description as `&lt;` and `&gt;`, so use square brackets for placeholders.

**Keep the body short.** The format recommends a `SKILL.md` under 500 lines
and about 5,000 tokens. Move long reference material to files in `references/`
and say in `SKILL.md` *when* to read each one. Keep file references one level
deep.

**Add only what the agent would get wrong.** The authoring guide asks, for
each line: would the agent get this wrong without it? If not, cut the line.
Two patterns it recommends are a "Gotchas" section and a validation loop (run
a check, fix, run again). The example below uses both.

**Where it goes.** Claude Code loads a project skill from
`.claude/skills/<name>/SKILL.md` and a personal skill from
`~/.claude/skills/<name>/SKILL.md`. Copilot reads `.github/skills`,
`.claude/skills` or `.agents/skills`. Gemini CLI reads `.gemini/skills/` or
`.agents/skills/`. Codex
scans `.agents/skills`. The folder `.agents/skills/` is therefore the
location most tools share; check your tool's page for the current rule.

## The example skill
This repository includes a working skill:
[`agentic/skills/new-hello-world/`](../../agentic/skills/new-hello-world/SKILL.md).
It turns the [spec and prompts](../../agentic/README.md) into one reusable
procedure: read the spec, copy the templates, register the folder, then run the
checks and report the output of `verify-all.sh`.

To try it in Claude Code, copy the folder into your working copy:

```sh
mkdir -p .claude/skills
cp -R agentic/skills/new-hello-world .claude/skills/
```

Then start Claude Code in that folder and ask for a new implementation, or type
`/new-hello-world`. For another tool, copy the folder to the path in the list
above.

What the example shows:

- **A description with the task and the trigger.** It says what the skill
  creates and when to use it.
- **A "done when" line that names a check.** The agent must paste the output
  of `verify-all.sh`; it cannot call the work done on its own word. This is the
  same rule as in the [method](method.md#why-the-verification-step-is-a-script).
- **A "Gotchas" section** with the traps this repository has hit: parallel
  verifiers clashing on port 8080, `zsh` and Node, and a new worktree that has
  no dependencies.
- **No `allowed-tools` field.** The skill does not grant itself any
  permission. Your permission settings decide what the agent may run.

How this was tested: the skill folder was copied into a scratch project and
Claude Code (run with `claude -p`) was asked to list it. It listed the skill
with the description above, which proves the file is found and its frontmatter
parses. The skill's whole procedure was not run end to end for this page, and
it was not tried in Copilot, Codex or Gemini CLI.

## Use an MCP server
The Model Context Protocol (MCP) is an open protocol that connects an LLM
application to external tools and data. A server offers three kinds of
feature: *tools* (actions), *resources* (data) and *prompts* (templates). The
client side of the protocol can also ask the user for input. Messages are
JSON-RPC 2.0. A server runs either as a program the client starts and talks to
over standard input and output (`stdio`), or as a web service over Streamable
HTTP.

In Claude Code you add a server with one command, and the `--transport`
flag picks the kind:

```sh
# A remote server over HTTP (the page says SSE is deprecated)
claude mcp add --transport http <name> <url>

# A local server, started by Claude Code; "--" separates Claude's options
# from the command that runs the server
claude mcp add --transport stdio <name> -- <command> [args...]

claude mcp list      # show the servers
claude mcp remove <name>
```

Claude Code has three scopes. The *local* scope (the default) and the *user*
scope are private and are stored in `~/.claude.json`. The *project* scope is
stored in a `.mcp.json` file in the project root, so it is shared through
version control. Other tools have their own commands and files; see the tool's
documentation.

Keep in mind that a protocol revision can change how servers work. The
revision dated 2026-07-28, which the specification site labels as the latest,
removes the `initialize` handshake and protocol-level sessions that earlier
revisions used. An SDK adopts a new revision on its own schedule, so check the
revision your SDK and your tool support.

## Find skills and servers
Start with the official sources. They are small, and they are the only ones
whose maintainers you can identify.

| Where | What you find | What to know |
|---|---|---|
| [MCP Registry](https://registry.modelcontextprotocol.io) | Metadata of publicly available servers: name, where the package or remote URL is, how to run it | The docs call it a preview; "breaking changes or data resets may occur". It holds metadata, not code |
| [`modelcontextprotocol/servers`](https://github.com/modelcontextprotocol/servers) | The reference servers (for example Fetch, Filesystem, Git, Memory, Time), and links to community servers | The README calls them "reference implementations" and "educational examples", not production-ready solutions. Servers for GitHub, Slack, PostgreSQL and others were moved to an archive |
| [MCP SDK page](https://modelcontextprotocol.io/docs/sdk) | The official SDKs, to write your own server | TypeScript, Python, C#, Go, Rust and Ruby are Tier 1; check the tiers for others |
| [agentskills.io](https://agentskills.io/home) | The specification and documentation for skills | It documents the format; it is not a store of skills |
| Your tool's own documentation | Skills and servers the vendor supports | Claude Code, Copilot, Codex and Gemini CLI each document their own list |
| Public repositories | Community skills and servers | Treat as unreviewed code (next section) |

When you search a public repository, prefer one with a clear license, recent
commits, a named maintainer, and a README that says what the server does and
which permissions it needs.

## Judge a skill or a server before you use it
A skill is text that the agent follows, and it can include scripts that the
agent runs. A server is a program that runs on your machine or a service that
receives your data. Either can do harm, by mistake or on purpose. Anthropic's
Claude Code documentation says: "Verify you trust each server before connecting
it. Servers that fetch external content can expose you to prompt injection
risk." Use this checklist before you add one.

1. **Source.** Who wrote it? Is the repository official, or does a person or
   a company you can identify maintain it? A name that looks like an official
   one is not proof; follow the link from the vendor's own page.
2. **Read it all.** Read `SKILL.md` and every file in `scripts/`. For a server,
   read what each tool does and which commands the install step runs. A
   `SKILL.md` can tell the agent to run a command; a script can do anything
   your user account can do.
3. **Permissions.** List what it would be allowed to do: files it reads or
   writes, commands it runs, network hosts it calls. Give the least that
   works. Check the `allowed-tools` field of a skill. The Claude Code
   documentation warns that "a skill can grant itself broad tool access" and
   says to review the `allowed-tools` of skills checked into a repository
   before you run Claude Code there.
4. **Project-scoped servers.** A `.mcp.json` file in a cloned repository starts
   programs. Claude Code asks for approval in interactive sessions before it
   uses such a server. Read the file before you approve; do not approve it
   by habit.
5. **Credentials.** Never write a secret in a prompt, a `SKILL.md` or a
   committed `.mcp.json`. For a `stdio` server, the MCP authorization
   specification says to take credentials from the environment. Use an
   environment variable that is not committed. Use a token that has the
   smallest scope and an expiry date.
6. **Untrusted content.** What a tool returns is data, not instruction. A web
   page, an issue or a file that a server fetches can contain text written to
   steer the agent. Keep a person in the loop for any action that writes,
   sends or deletes.
7. **Try it in a safe place first.** Use a throwaway repository or a worktree
   with no credentials, and read the diff afterwards.
8. **Pin and re-check.** Pin the version you reviewed. A server or skill that
   you update has to be reviewed again.

None of this removes the risk. It reduces it, and the last decision is yours.

## A2A: agents that talk to agents
MCP connects one agent to tools and data. The Agent2Agent (A2A) protocol
connects an agent to *other agents*. The project describes it as "an open
protocol enabling communication and interoperability between opaque agentic
applications"; opaque means that the caller does not see the other agent's
memory, tools or code.

The main ideas:

- **Agent Card.** A JSON file that says who the agent is, what it can do, where
  its endpoint is and how to sign in. By convention it is served at
  `/.well-known/agent-card.json` on the agent's domain.
- **Task.** A unit of work with an identifier and a life cycle. A client sends a
  message, and the remote agent answers with a message or a task and its
  **artifacts**, which are the outputs.
- **Bindings.** The specification defines JSON-RPC, gRPC and HTTP+JSON/REST.

At the time of reading, the project's site names version 1.0.0 as the latest
released version of the specification, and the repository's latest release is
v1.0.1 (28 May 2026). Official SDKs exist for Python, Go, Java, JavaScript,
C# and Rust. The project itself says it joined the Agentic AI Foundation, a
project of the Linux Foundation, and lists frameworks that support it; those
are the project's own statements.

For this repository, A2A is not needed to build one Hello World. It matters when
the planner, implementer and verifier run as separate services, possibly from
different vendors. This page does not include an A2A example,
and none was run.

## Sources
All pages were read on 2026-11-24. The research notes are kept by the
maintainers; each row names the page itself.

| Claim | Source |
|---|---|
| Agent Skills: open format, folder with `SKILL.md`, `scripts/`, `references/`, `assets/`, origin at Anthropic | agentskills.io, Overview: <https://agentskills.io/home> |
| Frontmatter fields and limits, `allowed-tools` experimental, 500 lines, one-level file references | agentskills.io, Specification: <https://agentskills.io/specification> |
| Authoring: add what the agent lacks, gotchas, validation loops, under 500 lines and 5,000 tokens | agentskills.io, Best practices: <https://agentskills.io/skill-creation/best-practices> |
| Claude Code skill locations, extra fields, `&lt;` display, `allowed-tools` warning | Anthropic, Extend Claude with skills: <https://code.claude.com/docs/en/skills> |
| Codex skills and `.agents/skills` | OpenAI, Agent Skills: <https://developers.openai.com/codex/skills> |
| Copilot skill folders and "open standard" | GitHub, About agent skills: <https://docs.github.com/en/copilot/concepts/agents/about-agent-skills> |
| Gemini CLI skill folders, "based on the Agent Skills open standard" | Google, Gemini CLI skills: <https://geminicli.com/docs/cli/skills/> |
| MCP overview, features, JSON-RPC, revision 2026-07-28 labeled latest | MCP, Specification: <https://modelcontextprotocol.io/specification/latest> |
| `stdio` and Streamable HTTP | MCP, Transports: <https://modelcontextprotocol.io/specification/latest/basic/transports> |
| Revision 2026-07-28 removes sessions and the `initialize` handshake | MCP, Changelog: <https://modelcontextprotocol.io/specification/2026-07-28/changelog> |
| `stdio` servers take credentials from the environment | MCP, Authorization: <https://modelcontextprotocol.io/specification/latest/basic/authorization> |
| SDK list and tiers | MCP, SDKs: <https://modelcontextprotocol.io/docs/sdk> |
| Registry preview, metadata only | MCP, Registry about: <https://modelcontextprotocol.io/registry/about> |
| Reference servers, "educational examples", archived servers | modelcontextprotocol/servers README: <https://github.com/modelcontextprotocol/servers> |
| `claude mcp add` forms, scopes, `.mcp.json`, trust warning, project-server approval | Anthropic, Connect Claude Code to tools via MCP: <https://code.claude.com/docs/en/mcp> |
| A2A purpose, Agent Card, tasks, bindings, version 1.0.0 | A2A Protocol: <https://a2a-protocol.org/latest/> and <https://a2a-protocol.org/latest/specification/> |
| Agent Card location | A2A, Agent discovery: <https://a2a-protocol.org/latest/topics/agent-discovery/> |
| Release v1.0.1 on 2026-05-28 | a2aproject/A2A releases: <https://api.github.com/repos/a2aproject/A2A/releases> |
| Official A2A SDKs | A2A, SDKs: <https://a2a-protocol.org/latest/sdk/> |
| A2A joined the Agentic AI Foundation (project's own statement) | A2A blog, 2026-08-27: <https://a2a-protocol.org/latest/blog/2026/08/27/a-new-chapter-for-a2a-joining-the-agentic-ai-foundation/> |

The comparison table, the checklist order and the advice on the example
skill are recommendations of this project and have no external source.
