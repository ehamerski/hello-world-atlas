# Agent frameworks

An agent framework is a library for building your own agent: you write the
instructions, the tools and the way several agents work together, and the
framework runs the loop that calls the model. This is different from the
[coding tools](tools.md), where the agent is already built and you only use it.

This page compares eleven open-source frameworks, explains the two styles that
most of them follow, and ends with two small working examples, one in
LangGraph and one in CrewAI. Each example asks a model to create one Hello
World folder and then checks the result with `run.sh --verify`.

Every fact in the tables was read on 2026-11-23 on the page linked in the
[Sources](#sources) section. Star counts and download counts are snapshots of
that day. Versions and names change quickly; open the linked page before you
decide.

- [Two styles](#two-styles)
- [Comparison](#comparison)
- [Status of each framework](#status-of-each-framework)
- [How the frameworks were chosen](#how-the-frameworks-were-chosen)
- [The two examples](#the-two-examples)
- [Choosing a framework](#choosing-a-framework)
- [Sources](#sources)

## Two styles
- **State graph.** You describe the work as nodes that read and write one shared
  state, and edges that say which node runs next. LangGraph, the Microsoft Agent
  Framework workflows, Pydantic Graph and Mastra workflows follow this style. It
  makes the order of steps explicit, so a person can see and test it.
- **Role-based team.** You describe agents by role, give each one tasks, and let
  the framework pass work between them. CrewAI calls these teams *crews* and
  also offers *flows* for event-driven control. The OpenAI Agents SDK and Google
  ADK also let one agent hand work to another.

Neither style is better. A graph gives you control; a team gives you less code
for open-ended work. The [multi-agent page](multi-agent.md) describes how people
and agents hand work to each other, which applies to both.

## Comparison
| Framework | Language | Model providers | Multi-agent model | State and memory | Tools and MCP |
|---|---|---|---|---|---|
| [LangChain and LangGraph](https://docs.langchain.com/oss/python/langgraph/overview) | Python | LangChain supplies the model integrations; LangGraph does not require LangChain | Low-level orchestration of stateful agents; multi-agent not described on the overview page | Short-term thread state and longer-term memory across sessions | LangChain integrations include tools and toolkits; MCP in LangGraph not confirmed |
| [CrewAI](https://github.com/crewAIInc/crewAI) | Python | Defaults to the OpenAI API; other models through connection options; Ollama and LM Studio named | Crews (role-based teams) and Flows (event-driven, stateful) | Flows manage state; memory listed as a capability, no detail | Built-in and custom tools; MCP listed as supported |
| [Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/overview/) | .NET, Python, Go (Go in public preview) | Microsoft Foundry, Anthropic, Azure OpenAI, OpenAI, Ollama and more | Graph-based and functional workflows; sequential, concurrent, group chat and handoff orchestrations | Agent session for state, context providers for memory, checkpoints | Tools and MCP clients |
| [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/) | Python, JavaScript and TypeScript | Provider-agnostic: Responses and Chat Completions APIs plus 100+ other models | Handoffs and agents as tools | Sessions, a persistent memory layer for working context | Function tools, hosted tools, MCP |
| [Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview) | Python, TypeScript | Not confirmed on the pages read | Subagents for focused subtasks | Sessions (resume, fork); skills, commands and memory loaded from `.claude/` | Built-in file, command and web-search tools; MCP |
| [Google ADK](https://adk.dev/) | Python, TypeScript, Go, Java, Kotlin | Optimized for Gemini but model-agnostic; adapters for Claude, OpenAI, Ollama, vLLM, LiteLLM, Gemma | Multi-agent orchestration, hierarchies, agent routing | Sessions, State, Events, Memory | Function, OpenAPI and MCP tools |
| [LlamaIndex](https://developers.llamaindex.ai/python/framework/understanding/agent/) | Python | The example uses OpenAI; Mistral, Anthropic and Gemini named as alternatives | `AgentWorkflow`, "capable of managing multiple agents" | A "Maintaining state" page exists; not read | Python functions or query engines; MCP has its own page, not read |
| [Pydantic AI](https://pydantic.dev/docs/ai/overview/) | Python | "Virtually every model and provider", including OpenAI, Anthropic, Google, Bedrock, Mistral, Ollama | Multi-agent collaboration; Pydantic Graph for typed control flow | Harness step persistence to a store you choose; durable execution engines | MCP is a core capability |
| [smolagents](https://github.com/huggingface/smolagents) | Python | Any model: local models, inference providers, LiteLLM | Multi-agent hierarchies; `CodeAgent` and `ToolCallingAgent` | Not confirmed | Tools; MCP tool loading |
| [Mastra](https://github.com/mastra-ai/mastra) | TypeScript | A router to 40+ providers through one interface | Graph workflow engine; agent-to-agent model not confirmed | Conversation history and "Observational Memory" | MCP servers expose agents and tools |
| [AWS Strands Agents](https://github.com/strands-agents/sdk-python) | Python, TypeScript | Amazon Bedrock, Anthropic, OpenAI and Gemini first-class; Ollama and more | Multi-agent patterns built in | Memory and session management supported | MCP support built in |

## Status of each framework
| Framework | Agent2Agent (A2A) | Human in the loop | License | Latest release | Usage |
|---|---|---|---|---|---|
| [LangChain and LangGraph](https://docs.langchain.com/oss/python/langgraph/overview) | Not confirmed | Pause, inspect or edit state, then continue | MIT | langgraph 1.2.24 (2026-11-20); langchain 1.5.2 (2026-11-18) | LangGraph 45.3k stars; LangChain 150.0k stars |
| [CrewAI](https://github.com/crewAIInc/crewAI) | Listed as supported, no detail | "Fully supports human-in-the-loop workflows" | MIT | 1.15.44 (2026-11-19) | 61.2k stars |
| [Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/overview/) | A2A hosting documented; "A2A 1.0 support coming soon" in the 1.0 post | Request and response mechanism; tool approval | MIT | agent-framework 1.26.0 (2026-11-12) | 180,615 PyPI downloads last month (from pypistats, not a Microsoft page); GitHub stars not confirmed |
| [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/) | Not confirmed | Built-in mechanisms | MIT | Python 0.25.0 (2026-11-18); JavaScript 0.22.0 | Python 30.8k stars; JavaScript 4.0k stars |
| [Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview) | Not confirmed | Permissions say which tools need approval | Python: MIT; TypeScript: type not named, governed by Anthropic's Commercial Terms | Python 0.2.187 (2026-11-20); TypeScript 0.3.330 (2026-11-20) | Python 8.6k stars; TypeScript 1.9k stars |
| [Google ADK](https://adk.dev/) | A2A section with expose and consume quickstarts | "Human input" page; action confirmations | Apache-2.0 | google-adk 2.15.0 (2026-11-20) | 22.3k stars |
| [LlamaIndex](https://developers.llamaindex.ai/python/framework/understanding/agent/) | Not confirmed | A "Human in the loop" page exists; not read | MIT | llama-index 0.14.26 (2026-11-13) | 53.0k stars |
| [Pydantic AI](https://pydantic.dev/docs/ai/overview/) | Not mentioned | Approval for tools | MIT | 2.71.0 (2026-11-19) | 21.4k stars |
| [smolagents](https://github.com/huggingface/smolagents) | Not confirmed | Not confirmed | Apache-2.0 (repository page) | 1.26.0 (2026-05-29) | 30.5k stars |
| [Mastra](https://github.com/mastra-ai/mastra) | Not confirmed | Suspend and resume for input or approval | Apache-2.0 core; `ee/` folders under the Mastra Enterprise License | @mastra/core 1.84.0 (2026-11-18) | 29.8k stars |
| [AWS Strands Agents](https://github.com/strands-agents/sdk-python) | Not confirmed | Not named; hooks and steering handlers exist | Apache-2.0 | strands-agents 1.65.0 (2026-11-13) | 9.3k stars |

Cells that say "not confirmed" mean that no official page read for this page stated it, not
that the feature is absent. The Microsoft Agent Framework release post of
2026-04-03 calls version 1.0 "the production-ready release"; it does not use the
words "general availability".

## How the frameworks were chosen
A framework is on this page when it met all three of these on 2026-11-23: its
official documentation is current, it had a release after 2026-05-23, and its own
pages show a usage figure. smolagents meets the release rule by six days, so
expect it to drop out soon.

The page does not cover agent products that you use rather than build with, such
as coding agents; those are on the [coding tools](tools.md) and
[cloud options](cloud.md) pages. For the A2A protocol itself, see
[Skills and MCP servers](skills-mcp.md#a2a-agents-that-talk-to-agents).

## The two examples
LangGraph and CrewAI were picked because they show the two styles above, both
are Python, and both are MIT licensed. Each example gives a model the job of
writing one Hello World implementation into a scratch folder, then runs
`sh run.sh --verify` on it and accepts the result only when the output is
exactly `Hello, World!`.

| | LangGraph | CrewAI |
|---|---|---|
| Folder | [`agentic/frameworks/langgraph`](../../agentic/frameworks/langgraph/README.md) | [`agentic/frameworks/crewai`](../../agentic/frameworks/crewai/README.md) |
| Style | A state graph: generate, write, verify, and a retry edge | Two agents (implementer and verifier) in one crew |
| Model | Anthropic `claude-haiku-5-5` | Anthropic `claude-haiku-5-5` |
| Needs | A Python 3.11 or 3.12 environment and the `ANTHROPIC_API_KEY` variable | The same |

Both examples read the key only from the environment variable and stop with a
"not run" message when it is missing. Calling the model costs money: set a
spending limit with your provider before the first run.

## Choosing a framework
Ask these questions in order.

1. **Which language does your team use?** For TypeScript only, look at Mastra
   and the JavaScript versions of the OpenAI Agents SDK and Claude Agent SDK.
   For .NET, the Microsoft Agent Framework and Google ADK (Java, Kotlin and Go
   as well) list it in the table.
2. **Which model provider are you tied to?** Most rows list several providers;
   the Claude Agent SDK row is the one where provider support was not confirmed.
3. **Do you need the order of steps to be fixed and testable?** Prefer a state
   graph.
4. **Do you need a person to approve steps?** Check the human-in-the-loop column
   and read that framework's own page, not only the one-line summary here.
5. **What does it cost to run?** Every framework calls a model that bills by use.
   Set a limit first.

The human gates of the [agentic method](method.md) apply to an agent built with
any of these. A framework builds the agent; it does not decide who approves its
output.

## Sources
All pages were read on 2026-11-23. Where an official page returned an error, the
fact is marked "not confirmed" in the tables. The version dates come from the
PyPI project pages and the GitHub release interface, and the star counts come
from the repository pages.

| Claim | Source |
|---|---|
| LangGraph: purpose, memory, human in the loop, install | LangChain, LangGraph overview: <https://docs.langchain.com/oss/python/langgraph/overview> |
| LangGraph: license, stars, features | <https://github.com/langchain-ai/langgraph> |
| LangGraph and LangChain releases, Python versions, license | <https://pypi.org/project/langgraph/> and <https://pypi.org/project/langchain/> |
| LangChain: stars, integrations | <https://github.com/langchain-ai/langchain> |
| CrewAI: crews, flows, providers, MCP, A2A, human in the loop, stars, license | <https://github.com/crewAIInc/crewAI> |
| CrewAI: release, Python versions | <https://pypi.org/project/crewai/> |
| CrewAI: crews and flows | CrewAI, Introduction: <https://docs.crewai.com/en/introduction> |
| Microsoft Agent Framework: languages, providers, workflows, memory, MCP, succession of Semantic Kernel and AutoGen | Microsoft Learn, Agent Framework overview: <https://learn.microsoft.com/en-us/agent-framework/overview/> |
| Microsoft Agent Framework: release, license | <https://pypi.org/project/agent-framework/> |
| Microsoft Agent Framework: version 1.0 and A2A wording | Microsoft, Version 1.0 post (2026-04-03): <https://devblogs.microsoft.com/agent-framework/microsoft-agent-framework-version-1-0/> |
| Microsoft Agent Framework: human in the loop, orchestrations | <https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop> |
| Microsoft Agent Framework: A2A hosting | <https://learn.microsoft.com/en-us/agent-framework/integrations/a2a> |
| Microsoft Agent Framework: monthly downloads | pypistats: <https://pypistats.org/api/packages/agent-framework/recent> |
| OpenAI Agents SDK: providers, handoffs, sessions, MCP, human in the loop, stars, license | <https://github.com/openai/openai-agents-python>, <https://openai.github.io/openai-agents-python/> and <https://pypi.org/project/openai-agents/> |
| OpenAI Agents SDK for JavaScript | <https://github.com/openai/openai-agents-js>, <https://registry.npmjs.org/@openai/agents> and <https://api.github.com/repos/openai/openai-agents-js/releases/latest> |
| Claude Agent SDK: capabilities, terms | Anthropic, Agent SDK overview: <https://code.claude.com/docs/en/agent-sdk/overview> |
| Claude Agent SDK: Python release, stars, license | <https://pypi.org/project/claude-agent-sdk/> and <https://github.com/anthropics/claude-agent-sdk-python> |
| Claude Agent SDK: TypeScript release, stars | <https://github.com/anthropics/claude-agent-sdk-typescript> and <https://api.github.com/repos/anthropics/claude-agent-sdk-typescript/releases/latest> |
| Google ADK: languages, models, multi-agent, state, tools, A2A, human input | <https://adk.dev/> |
| Google ADK: stars, license, release | <https://github.com/google/adk-python> and <https://pypi.org/project/google-adk/> |
| LlamaIndex: agents, workflows, providers | <https://developers.llamaindex.ai/python/framework/understanding/agent/> |
| LlamaIndex: stars, license, release | <https://github.com/run-llama/llama_index> and <https://pypi.org/project/llama-index/> |
| Pydantic AI: providers, graph, durable execution, MCP, approval | <https://pydantic.dev/docs/ai/overview/> |
| Pydantic AI: stars, license, release | <https://github.com/pydantic/pydantic-ai> and <https://pypi.org/project/pydantic-ai/> |
| smolagents: models, hierarchies, MCP, license, stars | <https://github.com/huggingface/smolagents> |
| smolagents: release | <https://pypi.org/project/smolagents/> |
| Mastra: providers, memory, MCP, workflows, license, stars | <https://github.com/mastra-ai/mastra> |
| Mastra: release | <https://api.github.com/repos/mastra-ai/mastra/releases/latest> and <https://registry.npmjs.org/@mastra/core/latest> |
| Strands Agents: providers, multi-agent, MCP, memory, license, stars | <https://github.com/strands-agents/sdk-python> |
| Strands Agents: release | <https://pypi.org/project/strands-agents/> |

Not confirmed on any page read: A2A for LangGraph, the OpenAI Agents SDK, the
Claude Agent SDK, LlamaIndex, Pydantic AI, smolagents, Mastra and Strands;
provider support in the Claude Agent SDK; smolagents memory and human in the
loop; Mastra multi-agent behavior; the details of the LlamaIndex state, human in
the loop and MCP pages; GitHub stars and releases of the Microsoft Agent
Framework (its repository pages returned an error). The two styles, the
selection questions and the advice in the last section are recommendations of
this project and have no external source.
