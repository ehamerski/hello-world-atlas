# Cloud options

A coding agent does not have to run on your laptop. This page covers three ways
to move the work to the cloud: **hosted coding agents**, which run a whole
session on the vendor's machines; **agents in CI**, which run inside a workflow
on a runner; and **managed agent platforms**, where you deploy an agent that you
built yourself. It ends with the choices for where the model runs and a
checklist for deciding.

Nothing here was run. Each option needs an account, a plan or a cloud project
that this project does not have, so the page is a reading of the vendors' own
documentation on 2026-11-24, not a tested guide. Plans, limits and names change
quickly; open the linked page before you decide.

- [Three kinds of cloud option](#three-kinds-of-cloud-option)
- [Hosted coding agents](#hosted-coding-agents)
- [Agents in CI](#agents-in-ci)
- [Managed agent platforms](#managed-agent-platforms)
- [Where the model runs](#where-the-model-runs)
- [What the method needs from any cloud option](#what-the-method-needs-from-any-cloud-option)
- [Sources](#sources)

## Three kinds of cloud option
| | Hosted coding agent | Agent in CI | Managed agent platform |
|---|---|---|---|
| What you get | A full coding session that clones your repository, edits, runs commands and opens a pull request | The vendor's CLI agent started by a workflow on a CI runner | A place to deploy and run an agent that you wrote with a framework |
| Who writes the agent | The vendor | The vendor | You |
| You start it from | A web page, a mobile app, an issue, a comment or a command | A GitHub event, such as an `@mention` or a label | Your own application, through an API |
| Fits the [agentic method](method.md) as | The implementer, working from a spec in the repository | The reviewer or the implementer, started by an event | The runtime for a [multi-agent setup](multi-agent.md) that you built |
| Use it when | You want the task to keep going while your computer is off | You want the agent in the same place as your tests | You are building a product that contains an agent |

For adding one Hello World implementation, the first two are the relevant ones.
The third is for building a system of agents, not for using one.

## Hosted coding agents
All four options below take a task, work in an isolated environment, and return
a branch or a pull request. They differ in where you start, which repositories
they accept, and what network access the environment has.

| Option (vendor) | Start from | Where it runs | Repository hosts | Network | Plan |
|---|---|---|---|---|---|
| [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web) (Anthropic) | claude.ai/code, the Claude mobile app, the Desktop app, `claude --cloud "<task>"`, scheduled tasks | An isolated VM managed by Anthropic, or the organization's self-hosted environment | GitHub for cloning and pull requests; other hosts can send a local bundle but cannot push back | Levels None, Limited (default) and Full | Pro, Max, Ultra, Team, and Enterprise seats that include Claude Code |
| [GitHub Copilot cloud agent](https://docs.github.com/en/copilot/concepts/copilot-surfaces/copilot-on-github) (GitHub) | Copilot home page, the Copilot panel in a file, issue or pull request, the dashboard, the Agents tab; automations on a schedule or repository event | A cloud sandbox (the default), a GitHub Actions-based environment, or a custom remote environment | GitHub | Honors repository and organization firewall allowlists | A paid Copilot plan, subject to organization and enterprise policy |
| [Codex cloud](https://learn.chatgpt.com/docs/cloud) (OpenAI) | Web or desktop ("Work in > Cloud"), mobile, the CLI, ChatGPT in Slack | A workspace for each task; the page does not say container or sandbox | Not stated on the page read | Internet off during the agent phase by default; set for each environment, with an allowlist | Named as part of ChatGPT plans; cloud-task access for the free tiers is not clear |
| [Jules](https://jules.google/docs) (Google) | The Jules web app | A virtual machine that clones your code | GitHub | Not described on the page read | A base plan with 15 daily tasks and 3 concurrent tasks; Pro and Ultra plans through a Google AI plan for individual Google accounts (page read 2026-12-07) |

None of the pages read for the first three gives a status label such as beta or
general availability. OpenAI has a separate Feature Maturity page, read on
2026-12-07, that defines the labels (under development, experimental, beta,
stable, deprecated); the text read does not say which label Codex cloud has.
The Jules page calls it "an experimental coding agent".

Points to know for each option:

- **Claude Code on the web.** Usage counts toward plan limits, and the page says
  there is no separate charge for the cloud VM. Git credentials stay outside the
  sandbox, and a proxy authenticates for the session. Cloud sessions are not
  available with Amazon Bedrock, Google Cloud's Agent Platform or other
  third-party providers, and not for organizations with Zero Data Retention or
  the HIPAA configuration. Auto-fix can watch a pull request and answer CI
  failures and review comments.
- **GitHub Copilot cloud agent.** Cloud and GitHub Actions compute draw on a
  monthly account allowance that is separate from AI credits. Cloud sandboxes
  do not support custom compute, Actions-specific setup steps or self-hosted
  runners. Actions sessions have a maximum run time of 59 minutes. The agent
  works on one branch at a time and opens one pull request for each task. The
  page that describes the new experience gives its start date as 2026-10-28
  for paid plans; free-plan users stay on the older Chat experience.
- **Codex cloud.** Setup scripts run with internet access; the agent phase does
  not unless you allow it. The documentation recommends limiting allowed HTTP
  methods to `GET`, `HEAD` and `OPTIONS`. A task keeps running while your
  computer sleeps.
- **Jules.** You approve a plan before it changes code. It reads `AGENTS.md` in
  the repository root. The limits are counted over a rolling 24 hours, as
  daily tasks and concurrent tasks, and differ by plan.

For this repository the same rule applies as on a laptop: put the spec and the
instruction file in the repository, give the agent a check it can run, and read
the diff before you accept it. A cloud session cannot use anything that is only
on your machine, such as the toolchains in `~/.local`; the install step in each
implementation must work from a clean machine, and the four options differ in
which toolchains and network access they allow. A GUI implementation (desktop
or mobile) cannot be verified in most of these environments, because none of the pages
read describes a display or an emulator.

## Agents in CI
Three vendors publish a GitHub Action that runs their command-line agent inside
a workflow. The action runs on the runner that your workflow chooses, so your
runner's cost, time limit and network rules apply.

| | Claude Code GitHub Action | Codex GitHub Action | `run-gemini-cli` |
|---|---|---|---|
| Repository | `anthropics/claude-code-action` | `openai/codex-action` | `google-github-actions/run-gemini-cli` |
| What it does | Answers `@claude` mentions in pull requests and issues, or runs a `prompt` on any GitHub event | Installs the Codex CLI and runs it with a proxy to the Responses API | Pull request review, issue triage, code analysis and changes, `@gemini-cli` mentions |
| Credentials | An Anthropic API key, an OAuth token for a Claude subscription, or workload identity federation; can route through Bedrock, Vertex AI or Foundry | An API key stored as an Actions secret | A Gemini API key stored as a secret |
| License | MIT | Apache-2.0 | Apache-2.0 |
| Releases | The list shows v1.0.289 (2026-11-23); the `latest` endpoint returns the moving tag `v1` | No GitHub release; newest tag v1.14 | v0.1.22 (2026-04-24) |

Safety points from the documentation:

- The Claude action requires that the user who triggers it has write access,
  and rejects bot actors unless they are listed in `allowed_bots`.
- The Codex action's example uses a permission profile that "does not grant
  network access"; keep the profile as small as the task allows.
- All three need a secret. Store it as an Actions secret, never in the
  workflow file, and grant the workflow only the permissions it uses.
- Treat the text of an issue or pull request as data. An agent that reads
  untrusted text and can push is a target for prompt injection; see
  [Judge a skill or a server before you use it](skills-mcp.md#judge-a-skill-or-a-server-before-you-use-it).
- Pin the action to a commit or a version you reviewed, as you would any
  third-party action.

An agent in CI is a good *reviewer* for the method: the workflow runs on every
pull request and compares the diff with the spec. It is a weaker *implementer*
for this repository, because the job needs the language toolchain on the
runner. The `verify-all.sh` script already installs what each implementation
needs, so the workflow can call it, but a runner with no display cannot check a
desktop or mobile implementation.

## Managed agent platforms
These three platforms host an agent that you built. They are not coding tools:
you bring the agent, written with a framework or your own code, and the
platform runs, scales and monitors it.

| | Amazon Bedrock AgentCore | Gemini Enterprise Agent Platform: Agent Runtime | Microsoft Foundry Agent Service |
|---|---|---|---|
| Vendor | AWS | Google Cloud | Microsoft |
| Hosts | Runtime (serverless), Harness, Memory, Gateway, Identity, Code Interpreter, Browser, Observability and more | A managed Agent Runtime, Sessions, Memory Bank, Example Store, Evaluation, sandboxed code execution | Prompt agents, voice-based prompt agents, hosted (containerized) agents |
| Frameworks named | CrewAI, LangGraph, LlamaIndex, Google ADK, OpenAI Agents SDK, Strands Agents, custom | ADK, LangChain, LangGraph, LlamaIndex Query Pipeline, AG2, custom | Agent Framework, LangGraph, OpenAI Agents SDK, Anthropic Agent SDK, Copilot SDK, custom |
| Protocols named | MCP and A2A | A2A; MCP is not mentioned on the page read | MCP and A2A |
| Isolation | Isolated microVM for each session | Sandboxed code execution | VM-isolated sandbox for each session |
| Pricing as stated | Consumption-based; Runtime billed per second on CPU and memory use | Not stated on the page read | CPU and memory of each session's sandbox; model and tool use billed separately |
| Release label on the page | Not stated | Not stated | Mixed: some parts generally available, some in preview |

Points to know:

- **Names move.** The Google page opens with "Gemini Enterprise Agent Platform"
  and also says "Agent Platform"; it redirects from an older `agent-builder`
  address. Another Anthropic page calls the same Google service "formerly
  Vertex AI". Check the product name before you search for documentation.
- **Protocols are a choice, not a given.** [MCP and A2A](skills-mcp.md) are
  supported to different degrees on each platform. If your agents need one of
  them, read that row on the vendor's page first.
- **Status labels.** Read the label for each feature. The Foundry page, for
  example, marks the agent optimizer and the Copilot harness as preview and
  A2A v1.0 as generally available.
- **Regions.** Each vendor lists the regions where a service is available, and
  the lists differ by feature. Check yours.

None of the three is needed to add a Hello World implementation.

## Where the model runs
Separate from where the *agent* runs is where the *model* runs. Anthropic's
Claude Code documents three cloud routes, each switched on with environment
variables:

| Route | Switch | Notes from the documentation |
|---|---|---|
| Amazon Bedrock | `CLAUDE_CODE_USE_BEDROCK=1` | AWS credential chain, SSO or a Bedrock API key. Anthropic's page lists features that the `bedrock-runtime` endpoint does not support, such as the Message Batches API, the Files API, Agent Skills and the MCP connector. |
| Google Cloud Agent Platform (formerly Vertex AI) | `CLAUDE_CODE_USE_VERTEX=1` | Needs the API enabled and model access in Model Garden; the page says approval may take 24 to 48 hours. Global, multi-region and regional endpoints exist, and model availability differs between them. |
| Microsoft Foundry | `CLAUDE_CODE_USE_FOUNDRY=1` | API key, Entra ID or a bearer token. Anthropic's page lists features that are not supported, and more of them when the model is hosted on Azure. |

Choosing one of these routes is a billing, data-location and access decision
for your organization. It does not change how you write a spec or what the
agent does. Note that Claude Code on the web does not run with these providers,
and the Claude Code GitHub Action can route through all three.

## What the method needs from any cloud option
The [agentic method](method.md) works the same in the cloud, but each step has
one extra question.

| Step | Question to ask before you use a cloud option |
|---|---|
| Spec | Is the spec in the repository, so the cloud agent can read it? An agent cannot read a file on your laptop. |
| Plan | Can you read and approve the plan before code changes? Jules and Copilot show a plan or research step; check the option you chose. |
| Implement | Does the environment have the toolchain and the network access that the install step needs? |
| Verify | Can the agent run `scripts/verify-all.sh` for the implementation? A GUI check needs a display. |
| Review | Does the result arrive as a branch or a pull request that a person reviews and merges? |
| Secrets | Which credential does the environment hold, how wide is its scope and who can read the session? |
| Cost | Which meter runs: plan usage, Actions minutes, API tokens, or compute for each session? Set a limit before the first run. |

The human gates stay where they are. A cloud agent that opens a pull request
makes the review step easier, because the diff is already in the place where
people review; it does not make the review optional.

## Sources
All pages were read on 2026-11-24. Where a vendor moved a page, the address
that served the content is given. The research notes are kept by the
maintainers; each row names the page itself. Prices and plan names are not
copied here because they change; open the page.

| Claim | Source |
|---|---|
| Claude Code on the web: start points, VM, plans, GitHub requirement, network, no cloud sessions on third-party providers, auto-fix, ZDR and HIPAA exclusion | Anthropic, Claude Code on the web: <https://code.claude.com/docs/en/claude-code-on-the-web> |
| Environment network levels None, Limited, Full | Anthropic, Cloud environments: <https://code.claude.com/docs/en/cloud-environments> |
| Copilot cloud agent: entry points, environments, plan, allowance, limits, start date | GitHub, Copilot on GitHub.com: <https://docs.github.com/en/copilot/concepts/copilot-surfaces/copilot-on-github> (served for `.../concepts/agents/coding-agent/about-coding-agent`) |
| Codex cloud: start points, workspace for each task | OpenAI, Codex cloud: <https://learn.chatgpt.com/docs/cloud> (redirect from `developers.openai.com/codex/cloud`) |
| Codex cloud internet access, allowlist, HTTP methods | OpenAI, Internet access: <https://learn.chatgpt.com/docs/cloud/internet-access> |
| Codex plans | OpenAI, Pricing: <https://learn.chatgpt.com/docs/pricing> |
| Jules: experimental label, flow, VM, `AGENTS.md` | Google, Jules docs: <https://jules.google/docs> |
| Jules limits and plans (15, 100 and 300 daily tasks over a rolling 24 hours for the three plans), read 2026-12-07 | Google, Jules usage limits: <https://jules.google/docs/usage-limits> |
| Definitions of the maturity labels, read 2026-12-07 | OpenAI, Feature Maturity: <https://learn.chatgpt.com/docs/feature-maturity> |
| Claude Code GitHub Action: events, credentials, providers, write-access rule, `allowed_bots` | Anthropic, Claude Code GitHub Actions: <https://code.claude.com/docs/en/github-actions> |
| Claude Code action: license, releases | `anthropics/claude-code-action`: <https://github.com/anthropics/claude-code-action> and <https://api.github.com/repos/anthropics/claude-code-action/releases> |
| Codex action: purpose, secret, permission profile | `openai/codex-action`: <https://github.com/openai/codex-action> |
| Codex action: license, tags, no release | <https://api.github.com/repos/openai/codex-action> and <https://api.github.com/repos/openai/codex-action/tags> |
| `run-gemini-cli`: purpose, secret, license | `google-github-actions/run-gemini-cli`: <https://github.com/google-github-actions/run-gemini-cli> |
| `run-gemini-cli` release v0.1.22 | <https://api.github.com/repos/google-github-actions/run-gemini-cli/releases/latest> |
| AgentCore: services, frameworks, protocols, microVM sessions | AWS, What is Amazon Bedrock AgentCore: <https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/what-is-bedrock-agentcore.html> |
| AgentCore Runtime and MCP | AWS, Runtime MCP: <https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/runtime-mcp.html> |
| AgentCore pricing model | AWS, AgentCore pricing: <https://aws.amazon.com/bedrock/agentcore/pricing/> |
| Google Agent Runtime: services, frameworks, A2A, name | Google Cloud, Agent Runtime overview: <https://docs.cloud.google.com/agent-builder/agent-engine/overview> |
| Foundry Agent Service: agent types, frameworks, MCP, A2A, status wording | Microsoft, Foundry Agent Service overview: <https://learn.microsoft.com/en-us/azure/foundry/agents/overview> |
| Foundry hosted agents: sandboxes, billing basis, regions | Microsoft, Hosted agents: <https://learn.microsoft.com/en-us/azure/foundry/agents/concepts/hosted-agents> |
| Claude Code on Bedrock | Anthropic, Claude Code on Amazon Bedrock: <https://code.claude.com/docs/en/amazon-bedrock> |
| Features not supported on `bedrock-runtime` | Anthropic, Claude on Amazon Bedrock: <https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy> |
| Claude Code on Google Cloud Agent Platform, "formerly Vertex AI" | Anthropic, Claude Code on Google Vertex AI: <https://code.claude.com/docs/en/google-vertex-ai> |
| Claude Code on Foundry | Anthropic, Claude Code on Microsoft Foundry: <https://code.claude.com/docs/en/microsoft-foundry> |
| Claude in Foundry: unsupported features | Anthropic, Claude in Microsoft Foundry: <https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry> |

Not confirmed on any page read: a general-availability or preview label for the
Copilot, Codex, Claude, AgentCore and Agent Runtime services; network
rules for Jules; whether Codex cloud uses a container. The comparison tables,
the questions in the last section and the advice about GUI implementations are
recommendations of this project and have no external source.
