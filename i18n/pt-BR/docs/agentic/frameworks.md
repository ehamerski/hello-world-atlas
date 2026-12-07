---
source: docs/agentic/frameworks.md
source_sha: ce59e0283e3eb2be0b298e01452a0eb7786c7d41
---
# Frameworks de agentes

Um framework de agentes é uma biblioteca para construir seu próprio agente: você
escreve as instruções, as ferramentas e a forma como vários agentes trabalham em
conjunto, e o framework executa o laço que chama o modelo. Isso é diferente das
[ferramentas de programação](tools.md), em que o agente já está construído e você
apenas o usa.

Esta página compara onze frameworks de código aberto, explica os dois estilos que
a maioria deles segue e termina com dois pequenos exemplos funcionais, um em
LangGraph e outro em CrewAI. Cada exemplo pede a um modelo que crie uma pasta de
Hello World e depois confere o resultado com `run.sh --verify`.

Todo fato das tabelas foi lido em 2026-11-23 na página indicada na seção
[Fontes](#fontes). As contagens de estrelas e de downloads são retratos desse
dia. Versões e nomes mudam rapidamente; abra a página indicada antes de decidir.

- [Dois estilos](#dois-estilos)
- [Comparação](#comparação)
- [Situação de cada framework](#situação-de-cada-framework)
- [Como os frameworks foram escolhidos](#como-os-frameworks-foram-escolhidos)
- [Os dois exemplos](#os-dois-exemplos)
- [Escolha de um framework](#escolha-de-um-framework)
- [Fontes](#fontes)

## Dois estilos
- **Grafo de estados.** Você descreve o trabalho como nós que leem e escrevem um
  estado compartilhado e como arestas que indicam qual nó é executado em
  seguida. O LangGraph, os workflows do Microsoft Agent Framework, o Pydantic
  Graph e os workflows do Mastra seguem esse estilo. Ele torna explícita a ordem
  das etapas, de modo que uma pessoa pode vê-la e testá-la.
- **Equipe baseada em papéis.** Você descreve os agentes por papel, atribui
  tarefas a cada um e deixa o framework repassar o trabalho entre eles. O CrewAI
  chama essas equipes de *crews* e também oferece *flows* para um controle
  orientado a eventos. O OpenAI Agents SDK e o Google ADK também permitem que um
  agente passe o trabalho a outro.

Nenhum dos estilos é melhor. Um grafo dá controle; uma equipe dá menos código
para um trabalho em aberto. A [página multiagente](multi-agent.md) descreve como
pessoas e agentes passam o trabalho uns aos outros, o que vale para os dois.

## Comparação
| Framework | Linguagem | Provedores de modelos | Modelo multiagente | Estado e memória | Ferramentas e MCP |
|---|---|---|---|---|---|
| [LangChain e LangGraph](https://docs.langchain.com/oss/python/langgraph/overview) | Python | O LangChain fornece as integrações de modelos; o LangGraph não exige o LangChain | Orquestração de baixo nível de agentes com estado; multiagente não descrito na página de visão geral | Estado de thread de curto prazo e memória de longo prazo entre sessões | As integrações do LangChain incluem ferramentas e toolkits; MCP no LangGraph não confirmado |
| [CrewAI](https://github.com/crewAIInc/crewAI) | Python | Usa a API da OpenAI por padrão; outros modelos por opções de conexão; Ollama e LM Studio citados | Crews (equipes baseadas em papéis) e Flows (orientados a eventos, com estado) | Os Flows gerenciam o estado; memória listada como recurso, sem detalhes | Ferramentas internas e personalizadas; MCP listado como aceito |
| [Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/overview/) | .NET, Python, Go (Go em preview público) | Microsoft Foundry, Anthropic, Azure OpenAI, OpenAI, Ollama e mais | Workflows baseados em grafo e funcionais; orquestrações sequencial, concorrente, de chat em grupo e de handoff | Sessão do agente para o estado, provedores de contexto para a memória, checkpoints | Ferramentas e clientes MCP |
| [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/) | Python, JavaScript e TypeScript | Independente de provedor: Responses e Chat Completions APIs e mais de 100 outros modelos | Handoffs e agentes como ferramentas | Sessões, uma camada de memória persistente para o contexto de trabalho | Ferramentas de função, ferramentas hospedadas, MCP |
| [Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview) | Python, TypeScript | Não confirmado nas páginas lidas | Subagentes para subtarefas focadas | Sessões (retomar, bifurcar); skills, comandos e memória carregados de `.claude/` | Ferramentas internas de arquivos, comandos e busca na web; MCP |
| [Google ADK](https://adk.dev/) | Python, TypeScript, Go, Java, Kotlin | Otimizado para o Gemini, mas independente de modelo; adaptadores para Claude, OpenAI, Ollama, vLLM, LiteLLM, Gemma | Orquestração multiagente, hierarquias, roteamento de agentes | Sessions, State, Events, Memory | Ferramentas de função, OpenAPI e MCP |
| [LlamaIndex](https://developers.llamaindex.ai/python/framework/understanding/agent/) | Python | O exemplo usa a OpenAI; Mistral, Anthropic e Gemini citados como alternativas | `AgentWorkflow`, "capable of managing multiple agents" (tradução livre: "capaz de gerenciar vários agentes") | Existe uma página "Maintaining state"; não lida | Funções Python ou query engines; o MCP tem página própria, não lida |
| [Pydantic AI](https://pydantic.dev/docs/ai/overview/) | Python | "Virtually every model and provider" (tradução livre: "praticamente todos os modelos e provedores"), incluindo OpenAI, Anthropic, Google, Bedrock, Mistral, Ollama | Colaboração multiagente; Pydantic Graph para fluxo de controle tipado | Persistência das etapas do harness em um repositório de sua escolha; mecanismos de execução durável | O MCP é um recurso central |
| [smolagents](https://github.com/huggingface/smolagents) | Python | Qualquer modelo: modelos locais, provedores de inferência, LiteLLM | Hierarquias multiagente; `CodeAgent` e `ToolCallingAgent` | Não confirmado | Ferramentas; carregamento de ferramentas MCP |
| [Mastra](https://github.com/mastra-ai/mastra) | TypeScript | Um roteador para mais de 40 provedores por uma única interface | Mecanismo de workflows em grafo; modelo agente a agente não confirmado | Histórico de conversas e "Observational Memory" | Servidores MCP expõem agentes e ferramentas |
| [AWS Strands Agents](https://github.com/strands-agents/sdk-python) | Python, TypeScript | Amazon Bedrock, Anthropic, OpenAI e Gemini como primeira classe; Ollama e mais | Padrões multiagente embutidos | Memória e gerenciamento de sessões aceitos | Suporte a MCP embutido |

## Situação de cada framework
| Framework | Agent2Agent (A2A) | Human in the loop | Licença | Versão mais recente | Uso |
|---|---|---|---|---|---|
| [LangChain e LangGraph](https://docs.langchain.com/oss/python/langgraph/overview) | Não confirmado | Pausar, inspecionar ou editar o estado e depois continuar | MIT | langgraph 1.2.24 (2026-11-20); langchain 1.5.2 (2026-11-18) | LangGraph 45,3 mil estrelas; LangChain 150,0 mil estrelas |
| [CrewAI](https://github.com/crewAIInc/crewAI) | Listado como aceito, sem detalhes | "Fully supports human-in-the-loop workflows" (tradução livre: "aceita totalmente workflows com humano no circuito") | MIT | 1.15.44 (2026-11-19) | 61,2 mil estrelas |
| [Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/overview/) | Hospedagem de A2A documentada; "A2A 1.0 support coming soon" (tradução livre: "suporte ao A2A 1.0 em breve") na publicação da versão 1.0 | Mecanismo de requisição e resposta; aprovação de ferramentas | MIT | agent-framework 1.26.0 (2026-11-12) | 180.615 downloads no PyPI no último mês (do pypistats, não de uma página da Microsoft); estrelas no GitHub não confirmadas |
| [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/) | Não confirmado | Mecanismos embutidos | MIT | Python 0.25.0 (2026-11-18); JavaScript 0.22.0 | Python 30,8 mil estrelas; JavaScript 4,0 mil estrelas |
| [Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview) | Não confirmado | As permissões dizem quais ferramentas precisam de aprovação | Python: MIT; TypeScript: tipo não nomeado, regido pelos Commercial Terms da Anthropic | Python 0.2.187 (2026-11-20); TypeScript 0.3.330 (2026-11-20) | Python 8,6 mil estrelas; TypeScript 1,9 mil estrelas |
| [Google ADK](https://adk.dev/) | Seção A2A com quickstarts para expor e consumir | Página "Human input"; confirmações de ações | Apache-2.0 | google-adk 2.15.0 (2026-11-20) | 22,3 mil estrelas |
| [LlamaIndex](https://developers.llamaindex.ai/python/framework/understanding/agent/) | Não confirmado | Existe uma página "Human in the loop"; não lida | MIT | llama-index 0.14.26 (2026-11-13) | 53,0 mil estrelas |
| [Pydantic AI](https://pydantic.dev/docs/ai/overview/) | Não mencionado | Aprovação para ferramentas | MIT | 2.71.0 (2026-11-19) | 21,4 mil estrelas |
| [smolagents](https://github.com/huggingface/smolagents) | Não confirmado | Não confirmado | Apache-2.0 (página do repositório) | 1.26.0 (2026-05-29) | 30,5 mil estrelas |
| [Mastra](https://github.com/mastra-ai/mastra) | Não confirmado | Suspender e retomar para entrada ou aprovação | Apache-2.0 no núcleo; pastas `ee/` sob a Mastra Enterprise License | @mastra/core 1.84.0 (2026-11-18) | 29,8 mil estrelas |
| [AWS Strands Agents](https://github.com/strands-agents/sdk-python) | Não confirmado | Não nomeado; existem hooks e steering handlers | Apache-2.0 | strands-agents 1.65.0 (2026-11-13) | 9,3 mil estrelas |

As células que dizem "não confirmado" significam que nenhuma página oficial lida para esta página
informava o dado, e não que o recurso não existe. A publicação da versão do
Microsoft Agent Framework de 2026-04-03 chama a versão 1.0 de "the
production-ready release" (tradução livre: "a versão pronta para produção"); ela
não usa as palavras "general availability".

## Como os frameworks foram escolhidos
Um framework está nesta página quando atendeu a todos estes três critérios em
2026-11-23: sua documentação oficial está atual, ele teve uma versão publicada
depois de 2026-05-23 e suas próprias páginas mostram um número de uso. O
smolagents atende ao critério de versão por seis dias; portanto, é de esperar
que saia em breve.

A página não cobre produtos de agentes que você usa, em vez de construir com
eles, como os agentes de programação; esses estão nas páginas de
[ferramentas de programação](tools.md) e de [opções na nuvem](cloud.md). Para o
próprio protocolo A2A, consulte
[Skills and MCP servers](skills-mcp.md#a2a-agents-that-talk-to-agents).

## Os dois exemplos
LangGraph e CrewAI foram escolhidos porque mostram os dois estilos acima, ambos
são Python e ambos têm licença MIT. Cada exemplo dá a um modelo a tarefa de
escrever uma implementação Hello World em uma pasta temporária, depois executa
`sh run.sh --verify` nela e só aceita o resultado quando a saída é exatamente
`Hello, World!`.

| | LangGraph | CrewAI |
|---|---|---|
| Pasta | [`agentic/frameworks/langgraph`](../../agentic/frameworks/langgraph/README.md) | [`agentic/frameworks/crewai`](../../agentic/frameworks/crewai/README.md) |
| Estilo | Um grafo de estados: gerar, escrever, verificar e uma aresta de nova tentativa | Dois agentes (implementador e verificador) em uma crew |
| Modelo | Anthropic `claude-haiku-5-5` | Anthropic `claude-haiku-5-5` |
| Requisitos | Um ambiente Python 3.11 ou 3.12 e a variável `ANTHROPIC_API_KEY` | Os mesmos |

Os dois exemplos leem a chave apenas da variável de ambiente e terminam com uma
mensagem "not run" quando ela está ausente. Chamar o modelo custa dinheiro:
defina um limite de gastos com seu provedor antes da primeira execução.

## Escolha de um framework
Faça estas perguntas na ordem.

1. **Qual linguagem sua equipe usa?** Para apenas TypeScript, veja o Mastra e as
   versões em JavaScript do OpenAI Agents SDK e do Claude Agent SDK. Para .NET,
   o Microsoft Agent Framework e o Google ADK (também Java, Kotlin e Go) o
   listam na tabela.
2. **A qual provedor de modelos você está preso?** A maioria das linhas lista
   vários provedores; a linha do Claude Agent SDK é aquela em que o suporte a
   provedores não foi confirmado.
3. **Você precisa que a ordem das etapas seja fixa e testável?** Prefira um
   grafo de estados.
4. **Você precisa que uma pessoa aprove etapas?** Confira a coluna de human in
   the loop e leia a página do próprio framework, não apenas o resumo de uma
   linha daqui.
5. **Quanto custa executá-lo?** Todo framework chama um modelo que cobra por uso.
   Defina primeiro um limite.

Os pontos de aprovação (gates) humanos do [método agêntico](method.md) valem para um agente construído
com qualquer um deles. Um framework constrói o agente; ele não decide quem
aprova sua saída.

## Fontes
Todas as páginas foram lidas em 2026-11-23. Quando uma página oficial retornou
um erro, o fato está marcado como "não confirmado" nas tabelas. As datas das
versões vêm das páginas de projeto do PyPI e da interface de releases do GitHub,
e as contagens de estrelas vêm das páginas dos repositórios.

| Afirmação | Fonte |
|---|---|
| LangGraph: finalidade, memória, human in the loop, instalação | LangChain, LangGraph overview: <https://docs.langchain.com/oss/python/langgraph/overview> |
| LangGraph: licença, estrelas, recursos | <https://github.com/langchain-ai/langgraph> |
| Versões do LangGraph e do LangChain, versões do Python, licença | <https://pypi.org/project/langgraph/> e <https://pypi.org/project/langchain/> |
| LangChain: estrelas, integrações | <https://github.com/langchain-ai/langchain> |
| CrewAI: crews, flows, provedores, MCP, A2A, human in the loop, estrelas, licença | <https://github.com/crewAIInc/crewAI> |
| CrewAI: versão, versões do Python | <https://pypi.org/project/crewai/> |
| CrewAI: crews e flows | CrewAI, Introduction: <https://docs.crewai.com/en/introduction> |
| Microsoft Agent Framework: linguagens, provedores, workflows, memória, MCP, sucessão do Semantic Kernel e do AutoGen | Microsoft Learn, Agent Framework overview: <https://learn.microsoft.com/en-us/agent-framework/overview/> |
| Microsoft Agent Framework: versão, licença | <https://pypi.org/project/agent-framework/> |
| Microsoft Agent Framework: versão 1.0 e texto sobre A2A | Microsoft, Version 1.0 post (2026-04-03): <https://devblogs.microsoft.com/agent-framework/microsoft-agent-framework-version-1-0/> |
| Microsoft Agent Framework: human in the loop, orquestrações | <https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop> |
| Microsoft Agent Framework: hospedagem de A2A | <https://learn.microsoft.com/en-us/agent-framework/integrations/a2a> |
| Microsoft Agent Framework: downloads mensais | pypistats: <https://pypistats.org/api/packages/agent-framework/recent> |
| OpenAI Agents SDK: provedores, handoffs, sessões, MCP, human in the loop, estrelas, licença | <https://github.com/openai/openai-agents-python>, <https://openai.github.io/openai-agents-python/> e <https://pypi.org/project/openai-agents/> |
| OpenAI Agents SDK para JavaScript | <https://github.com/openai/openai-agents-js>, <https://registry.npmjs.org/@openai/agents> e <https://api.github.com/repos/openai/openai-agents-js/releases/latest> |
| Claude Agent SDK: recursos, termos | Anthropic, Agent SDK overview: <https://code.claude.com/docs/en/agent-sdk/overview> |
| Claude Agent SDK: versão Python, estrelas, licença | <https://pypi.org/project/claude-agent-sdk/> e <https://github.com/anthropics/claude-agent-sdk-python> |
| Claude Agent SDK: versão TypeScript, estrelas | <https://github.com/anthropics/claude-agent-sdk-typescript> e <https://api.github.com/repos/anthropics/claude-agent-sdk-typescript/releases/latest> |
| Google ADK: linguagens, modelos, multiagente, estado, ferramentas, A2A, human input | <https://adk.dev/> |
| Google ADK: estrelas, licença, versão | <https://github.com/google/adk-python> e <https://pypi.org/project/google-adk/> |
| LlamaIndex: agentes, workflows, provedores | <https://developers.llamaindex.ai/python/framework/understanding/agent/> |
| LlamaIndex: estrelas, licença, versão | <https://github.com/run-llama/llama_index> e <https://pypi.org/project/llama-index/> |
| Pydantic AI: provedores, grafo, execução durável, MCP, aprovação | <https://pydantic.dev/docs/ai/overview/> |
| Pydantic AI: estrelas, licença, versão | <https://github.com/pydantic/pydantic-ai> e <https://pypi.org/project/pydantic-ai/> |
| smolagents: modelos, hierarquias, MCP, licença, estrelas | <https://github.com/huggingface/smolagents> |
| smolagents: versão | <https://pypi.org/project/smolagents/> |
| Mastra: provedores, memória, MCP, workflows, licença, estrelas | <https://github.com/mastra-ai/mastra> |
| Mastra: versão | <https://api.github.com/repos/mastra-ai/mastra/releases/latest> e <https://registry.npmjs.org/@mastra/core/latest> |
| Strands Agents: provedores, multiagente, MCP, memória, licença, estrelas | <https://github.com/strands-agents/sdk-python> |
| Strands Agents: versão | <https://pypi.org/project/strands-agents/> |

Não confirmado em nenhuma página lida: A2A para LangGraph, OpenAI Agents SDK,
Claude Agent SDK, LlamaIndex, Pydantic AI, smolagents, Mastra e Strands; suporte
a provedores no Claude Agent SDK; memória e human in the loop do smolagents;
comportamento multiagente do Mastra; os detalhes das páginas de estado, human in
the loop e MCP do LlamaIndex; estrelas e versões do Microsoft Agent Framework no
GitHub (as páginas de seu repositório retornaram um erro). Os dois estilos, as
perguntas de seleção e o conselho da última seção são recomendações deste
projeto e não têm fonte externa.
