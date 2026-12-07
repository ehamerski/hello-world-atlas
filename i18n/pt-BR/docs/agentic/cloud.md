---
source: docs/agentic/cloud.md
source_sha: 0fa6fac3cfcc4d7d9dd930c6598289155e736401
---
# Opções na nuvem

Um agente de programação não precisa ser executado em seu notebook. Esta página
trata de três formas de levar o trabalho para a nuvem: os **agentes de
programação hospedados**, que executam uma sessão inteira nas máquinas do
fornecedor; os **agentes em CI**, que são executados dentro de um workflow em um
runner; e as **plataformas gerenciadas de agentes**, nas quais você implanta um
agente que construiu por conta própria. A página termina com as opções para
escolher onde o modelo é executado e com uma lista de verificação para decidir.

Nada do que está aqui foi executado. Cada opção exige uma conta, um plano ou um
projeto na nuvem que este projeto não tem; por isso, a página é uma leitura da
documentação dos próprios fornecedores em 2026-11-24, e não um guia testado.
Planos, limites e nomes mudam rapidamente; abra a página indicada antes de
decidir.

- [Três tipos de opção na nuvem](#três-tipos-de-opção-na-nuvem)
- [Agentes de programação hospedados](#agentes-de-programação-hospedados)
- [Agentes em CI](#agentes-em-ci)
- [Plataformas gerenciadas de agentes](#plataformas-gerenciadas-de-agentes)
- [Onde o modelo é executado](#onde-o-modelo-é-executado)
- [O que o método exige de qualquer opção na nuvem](#o-que-o-método-exige-de-qualquer-opção-na-nuvem)
- [Fontes](#fontes)

## Três tipos de opção na nuvem
| | Agente de programação hospedado | Agente em CI | Plataforma gerenciada de agentes |
|---|---|---|---|
| O que você recebe | Uma sessão completa de programação que clona seu repositório, edita, executa comandos e abre um pull request | O agente de CLI do fornecedor, iniciado por um workflow em um runner de CI | Um local para implantar e executar um agente que você escreveu com um framework |
| Quem escreve o agente | O fornecedor | O fornecedor | Você |
| Você o inicia a partir de | Uma página web, um aplicativo mobile, uma issue, um comentário ou um comando | Um evento do GitHub, como uma `@mention` ou um rótulo | Seu próprio aplicativo, por meio de uma API |
| Encaixa-se no [método agêntico](method.md) como | O implementador, que trabalha a partir de uma especificação no repositório | O revisor ou o implementador, iniciado por um evento | O runtime de uma [configuração multiagente](multi-agent.md) que você construiu |
| Use quando | Você quer que a tarefa continue com o computador desligado | Você quer o agente no mesmo lugar que seus testes | Você está construindo um produto que contém um agente |

Para adicionar uma implementação Hello World, os dois primeiros são os
relevantes. O terceiro serve para construir um sistema de agentes, não para
usar um.

## Agentes de programação hospedados
Todas as quatro opções abaixo recebem uma tarefa, trabalham em um ambiente
isolado e devolvem uma branch ou um pull request. Elas diferem quanto ao ponto
de início, aos repositórios que aceitam e ao acesso de rede que o ambiente tem.

| Opção (fornecedor) | Início a partir de | Onde é executada | Hosts de repositório | Rede | Plano |
|---|---|---|---|---|---|
| [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web) (Anthropic) | claude.ai/code, o aplicativo mobile do Claude, o aplicativo Desktop, `claude --cloud "<task>"`, tarefas agendadas | Uma VM isolada gerenciada pela Anthropic ou o ambiente auto-hospedado da organização | GitHub para clonagem e pull requests; outros hosts podem enviar um bundle local, mas não podem receber push de volta | Níveis None, Limited (padrão) e Full | Pro, Max, Ultra, Team e assentos Enterprise que incluem o Claude Code |
| [GitHub Copilot cloud agent](https://docs.github.com/en/copilot/concepts/copilot-surfaces/copilot-on-github) (GitHub) | Página inicial do Copilot, painel do Copilot em um arquivo, issue ou pull request, o painel do GitHub, a aba Agents; automações em um cronograma ou em um evento do repositório | Um sandbox na nuvem (o padrão), um ambiente baseado no GitHub Actions ou um ambiente remoto personalizado | GitHub | Respeita as listas de permissão de firewall do repositório e da organização | Um plano pago do Copilot, sujeito à política da organização e da empresa |
| [Codex cloud](https://learn.chatgpt.com/docs/cloud) (OpenAI) | Web ou desktop ("Work in > Cloud"), mobile, a CLI, ChatGPT no Slack | Um workspace para cada tarefa; a página não diz se é contêiner ou sandbox | Não informado na página lida | Internet desativada na fase do agente por padrão; configurada para cada ambiente, com uma lista de permissão | Citada como parte dos planos do ChatGPT; o acesso a tarefas na nuvem nos planos gratuitos não é claro |
| [Jules](https://jules.google/docs) (Google) | O aplicativo web do Jules | Uma máquina virtual que clona seu código | GitHub | Não descrita na página lida | Um plano básico com 15 tarefas diárias e 3 tarefas simultâneas; planos Pro e Ultra por meio de um plano Google AI para contas Google individuais (página lida em 2026-12-07) |

Nenhuma das páginas lidas para as três primeiras traz um rótulo de situação,
como beta ou disponibilidade geral. A OpenAI tem uma página separada, Feature
Maturity, lida em 2026-12-07, que define os rótulos (under development,
experimental, beta, stable, deprecated); o texto lido não diz qual rótulo o
Codex cloud tem. A página do Jules o chama de "an
experimental coding agent" (tradução livre: "um agente de programação
experimental").

Pontos a conhecer em cada opção:

- **Claude Code on the web.** O uso conta para os limites do plano, e a página
  diz que não há cobrança separada pela VM na nuvem. As credenciais do Git
  ficam fora do sandbox, e um proxy autentica durante a sessão. As sessões na
  nuvem não estão disponíveis com o Amazon Bedrock, o Agent Platform do Google
  Cloud ou outros provedores de terceiros, nem para organizações com Zero Data
  Retention ou com a configuração HIPAA. O Auto-fix pode acompanhar um pull
  request e responder a falhas de CI e a comentários de revisão.
- **GitHub Copilot cloud agent.** A computação na nuvem e no GitHub Actions usa
  uma franquia mensal da conta, separada dos créditos de IA. Os sandboxes na
  nuvem não aceitam computação personalizada, etapas de configuração
  específicas do Actions nem runners auto-hospedados. As sessões do Actions têm
  um tempo máximo de execução de 59 minutos. O agente trabalha em uma branch
  por vez e abre um pull request para cada tarefa. A página que descreve a nova
  experiência informa a data de início como 2026-10-28 para os planos pagos;
  usuários do plano gratuito permanecem na experiência anterior do Chat.
- **Codex cloud.** Os scripts de configuração são executados com acesso à
  internet; a fase do agente, não, a menos que você permita. A documentação
  recomenda limitar os métodos HTTP permitidos a `GET`, `HEAD` e `OPTIONS`. Uma
  tarefa continua em execução enquanto o computador está em repouso.
- **Jules.** Você aprova um plano antes que ele altere o código. Ele lê o
  `AGENTS.md` na raiz do repositório. Os limites são contados em 24 horas
  móveis, como tarefas diárias e tarefas simultâneas, e variam conforme o plano.

Para este repositório, vale a mesma regra de um notebook: coloque a
especificação e o arquivo de instruções no repositório, dê ao agente uma
verificação que ele possa executar e leia o diff antes de aceitá-lo. Uma sessão
na nuvem não pode usar nada que esteja apenas em sua máquina, como as toolchains
em `~/.local`; a etapa de instalação de cada implementação deve funcionar a
partir de uma máquina limpa, e as quatro opções diferem quanto às toolchains e ao
acesso de rede que permitem. Uma implementação com GUI (desktop ou mobile) não
pode ser verificada na maioria desses ambientes, porque nenhuma das páginas
lidas descreve uma tela ou um emulador.

## Agentes em CI
Três fornecedores publicam um GitHub Action que executa seu agente de linha de
comando dentro de um workflow. A action é executada no runner que seu workflow
escolhe; portanto, aplicam-se o custo, o limite de tempo e as regras de rede do
seu runner.

| | Claude Code GitHub Action | Codex GitHub Action | `run-gemini-cli` |
|---|---|---|---|
| Repositório | `anthropics/claude-code-action` | `openai/codex-action` | `google-github-actions/run-gemini-cli` |
| O que faz | Responde a menções `@claude` em pull requests e issues, ou executa um `prompt` em qualquer evento do GitHub | Instala a CLI do Codex e a executa com um proxy para a Responses API | Revisão de pull requests, triagem de issues, análise e alterações de código, menções `@gemini-cli` |
| Credenciais | Uma chave de API da Anthropic, um token OAuth para uma assinatura do Claude ou workload identity federation; pode passar pelo Bedrock, Vertex AI ou Foundry | Uma chave de API guardada como secret do Actions | Uma chave de API do Gemini guardada como secret |
| Licença | MIT | Apache-2.0 | Apache-2.0 |
| Versões | A lista mostra v1.0.289 (2026-11-23); o endpoint `latest` retorna a tag móvel `v1` | Sem release no GitHub; tag mais recente v1.14 | v0.1.22 (2026-04-24) |

Pontos de segurança da documentação:

- A action do Claude exige que o usuário que a aciona tenha acesso de escrita e
  rejeita atores que sejam bots, a menos que estejam listados em
  `allowed_bots`.
- O exemplo da action do Codex usa um perfil de permissão que "does not grant
  network access" (tradução livre: "não concede acesso à rede"); mantenha o
  perfil tão pequeno quanto a tarefa permitir.
- As três precisam de um secret. Guarde-o como secret do Actions, nunca no
  arquivo do workflow, e conceda ao workflow apenas as permissões que ele usa.
- Trate o texto de uma issue ou de um pull request como dados. Um agente que lê
  texto não confiável e pode fazer push é alvo de injeção de prompt; consulte
  [Judge a skill or a server before you use it](skills-mcp.md#judge-a-skill-or-a-server-before-you-use-it).
- Fixe a action em um commit ou em uma versão que você revisou, como faria com
  qualquer action de terceiros.

Um agente em CI é um bom *revisor* para o método: o workflow é executado em todo
pull request e compara o diff com a especificação. É um *implementador* mais
fraco para este repositório, porque o job precisa da toolchain da linguagem no
runner. O script `verify-all.sh` já instala o que cada implementação precisa;
assim, o workflow pode chamá-lo, mas um runner sem tela não consegue verificar
uma implementação desktop ou mobile.

## Plataformas gerenciadas de agentes
Estas três plataformas hospedam um agente que você construiu. Elas não são
ferramentas de programação: você traz o agente, escrito com um framework ou com
código próprio, e a plataforma o executa, o escala e o monitora.

| | Amazon Bedrock AgentCore | Gemini Enterprise Agent Platform: Agent Runtime | Microsoft Foundry Agent Service |
|---|---|---|---|
| Fornecedor | AWS | Google Cloud | Microsoft |
| Hospeda | Runtime (serverless), Harness, Memory, Gateway, Identity, Code Interpreter, Browser, Observability e mais | Um Agent Runtime gerenciado, Sessions, Memory Bank, Example Store, Evaluation, execução de código em sandbox | Agentes de prompt, agentes de prompt baseados em voz, agentes hospedados (em contêineres) |
| Frameworks citados | CrewAI, LangGraph, LlamaIndex, Google ADK, OpenAI Agents SDK, Strands Agents, personalizado | ADK, LangChain, LangGraph, LlamaIndex Query Pipeline, AG2, personalizado | Agent Framework, LangGraph, OpenAI Agents SDK, Anthropic Agent SDK, Copilot SDK, personalizado |
| Protocolos citados | MCP e A2A | A2A; o MCP não é mencionado na página lida | MCP e A2A |
| Isolamento | MicroVM isolada para cada sessão | Execução de código em sandbox | Sandbox isolado por VM para cada sessão |
| Preços conforme informado | Baseado em consumo; o Runtime é cobrado por segundo, pelo uso de CPU e memória | Não informado na página lida | CPU e memória do sandbox de cada sessão; o uso de modelo e de ferramentas é cobrado separadamente |
| Rótulo de lançamento na página | Não informado | Não informado | Misto: algumas partes com disponibilidade geral, outras em preview |

Pontos a conhecer:

- **Os nomes mudam.** A página do Google abre com "Gemini Enterprise Agent
  Platform" e também diz "Agent Platform"; ela redireciona de um endereço
  `agent-builder` mais antigo. Outra página da Anthropic chama o mesmo serviço
  do Google de "formerly Vertex AI" (tradução livre: "anteriormente Vertex
  AI"). Confira o nome do produto antes de procurar a documentação.
- **Os protocolos são uma escolha, não uma garantia.** [MCP e A2A](skills-mcp.md)
  têm níveis diferentes de suporte em cada plataforma. Se seus agentes precisam
  de um deles, leia primeiro essa linha na página do fornecedor.
- **Rótulos de situação.** Leia o rótulo de cada recurso. A página do Foundry,
  por exemplo, marca o agent optimizer e o Copilot harness como preview e o A2A
  v1.0 como de disponibilidade geral.
- **Regiões.** Cada fornecedor lista as regiões em que um serviço está
  disponível, e as listas diferem por recurso. Confira a sua.

Nenhuma das três é necessária para adicionar uma implementação Hello World.

## Onde o modelo é executado
Separado do lugar em que o *agente* é executado está o lugar em que o *modelo* é
executado. O Claude Code, da Anthropic, documenta três rotas na nuvem, cada uma
ativada com variáveis de ambiente:

| Rota | Ativação | Observações da documentação |
|---|---|---|
| Amazon Bedrock | `CLAUDE_CODE_USE_BEDROCK=1` | Cadeia de credenciais da AWS, SSO ou uma chave de API do Bedrock. A página da Anthropic lista recursos que o endpoint `bedrock-runtime` não aceita, como a Message Batches API, a Files API, o Agent Skills e o conector MCP. |
| Google Cloud Agent Platform (anteriormente Vertex AI) | `CLAUDE_CODE_USE_VERTEX=1` | Exige a API ativada e acesso ao modelo no Model Garden; a página diz que a aprovação pode levar de 24 a 48 horas. Existem endpoints globais, multirregionais e regionais, e a disponibilidade de modelos difere entre eles. |
| Microsoft Foundry | `CLAUDE_CODE_USE_FOUNDRY=1` | Chave de API, Entra ID ou um bearer token. A página da Anthropic lista recursos que não são aceitos, e mais deles quando o modelo é hospedado no Azure. |

Escolher uma dessas rotas é uma decisão de cobrança, de localização dos dados e
de acesso da sua organização. Ela não altera a forma de escrever uma
especificação nem o que o agente faz. Note que o Claude Code on the web não é
executado com esses provedores, e que o Claude Code GitHub Action pode passar
pelos três.

## O que o método exige de qualquer opção na nuvem
O [método agêntico](method.md) funciona da mesma forma na nuvem, mas cada etapa
traz uma pergunta a mais.

| Etapa | Pergunta a fazer antes de usar uma opção na nuvem |
|---|---|
| Especificação | A especificação está no repositório, de modo que o agente na nuvem possa lê-la? Um agente não consegue ler um arquivo em seu notebook. |
| Plano | Você pode ler e aprovar o plano antes de o código mudar? O Jules e o Copilot mostram uma etapa de plano ou de pesquisa; confira a opção escolhida. |
| Implementação | O ambiente tem a toolchain e o acesso de rede de que a etapa de instalação precisa? |
| Verificação | O agente consegue executar `scripts/verify-all.sh` para a implementação? Uma verificação de GUI exige uma tela. |
| Revisão | O resultado chega como uma branch ou um pull request que uma pessoa revisa e integra? |
| Secrets | Qual credencial o ambiente guarda, qual é a amplitude de seu escopo e quem pode ler a sessão? |
| Custo | Qual medidor está em funcionamento: uso do plano, minutos do Actions, tokens de API ou computação por sessão? Defina um limite antes da primeira execução. |

Os pontos de aprovação (gates) humanos permanecem onde estão. Um agente na nuvem que abre um
pull request facilita a etapa de revisão, porque o diff já está no lugar em que
as pessoas revisam; isso não torna a revisão opcional.

## Fontes
Todas as páginas foram lidas em 2026-11-24. Quando um fornecedor mudou uma
página de lugar, é indicado o endereço que serviu o conteúdo. As notas de
pesquisa ficam com os mantenedores; cada linha nomeia a própria página. Preços e
nomes de planos não são copiados aqui porque mudam; abra a página.

| Afirmação | Fonte |
|---|---|
| Claude Code on the web: pontos de início, VM, planos, exigência do GitHub, rede, sem sessões na nuvem em provedores de terceiros, auto-fix, exclusão de ZDR e HIPAA | Anthropic, Claude Code on the web: <https://code.claude.com/docs/en/claude-code-on-the-web> |
| Níveis de rede do ambiente None, Limited, Full | Anthropic, Cloud environments: <https://code.claude.com/docs/en/cloud-environments> |
| Copilot cloud agent: pontos de entrada, ambientes, plano, franquia, limites, data de início | GitHub, Copilot on GitHub.com: <https://docs.github.com/en/copilot/concepts/copilot-surfaces/copilot-on-github> (servida para `.../concepts/agents/coding-agent/about-coding-agent`) |
| Codex cloud: pontos de início, workspace para cada tarefa | OpenAI, Codex cloud: <https://learn.chatgpt.com/docs/cloud> (redirecionamento de `developers.openai.com/codex/cloud`) |
| Acesso à internet do Codex cloud, lista de permissão, métodos HTTP | OpenAI, Internet access: <https://learn.chatgpt.com/docs/cloud/internet-access> |
| Planos do Codex | OpenAI, Pricing: <https://learn.chatgpt.com/docs/pricing> |
| Jules: rótulo experimental, fluxo, VM, `AGENTS.md` | Google, Jules docs: <https://jules.google/docs> |
| Limites e planos do Jules (15, 100 e 300 tarefas diárias em 24 horas móveis para os três planos), lidos em 2026-12-07 | Google, Jules usage limits: <https://jules.google/docs/usage-limits> |
| Definições dos rótulos de maturidade, lidas em 2026-12-07 | OpenAI, Feature Maturity: <https://learn.chatgpt.com/docs/feature-maturity> |
| Claude Code GitHub Action: eventos, credenciais, provedores, regra de acesso de escrita, `allowed_bots` | Anthropic, Claude Code GitHub Actions: <https://code.claude.com/docs/en/github-actions> |
| Claude Code action: licença, versões | `anthropics/claude-code-action`: <https://github.com/anthropics/claude-code-action> e <https://api.github.com/repos/anthropics/claude-code-action/releases> |
| Codex action: finalidade, secret, perfil de permissão | `openai/codex-action`: <https://github.com/openai/codex-action> |
| Codex action: licença, tags, sem release | <https://api.github.com/repos/openai/codex-action> e <https://api.github.com/repos/openai/codex-action/tags> |
| `run-gemini-cli`: finalidade, secret, licença | `google-github-actions/run-gemini-cli`: <https://github.com/google-github-actions/run-gemini-cli> |
| Versão v0.1.22 do `run-gemini-cli` | <https://api.github.com/repos/google-github-actions/run-gemini-cli/releases/latest> |
| AgentCore: serviços, frameworks, protocolos, sessões em microVM | AWS, What is Amazon Bedrock AgentCore: <https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/what-is-bedrock-agentcore.html> |
| AgentCore Runtime e MCP | AWS, Runtime MCP: <https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/runtime-mcp.html> |
| Modelo de preços do AgentCore | AWS, AgentCore pricing: <https://aws.amazon.com/bedrock/agentcore/pricing/> |
| Google Agent Runtime: serviços, frameworks, A2A, nome | Google Cloud, Agent Runtime overview: <https://docs.cloud.google.com/agent-builder/agent-engine/overview> |
| Foundry Agent Service: tipos de agente, frameworks, MCP, A2A, termos de situação | Microsoft, Foundry Agent Service overview: <https://learn.microsoft.com/en-us/azure/foundry/agents/overview> |
| Agentes hospedados do Foundry: sandboxes, base de cobrança, regiões | Microsoft, Hosted agents: <https://learn.microsoft.com/en-us/azure/foundry/agents/concepts/hosted-agents> |
| Claude Code no Bedrock | Anthropic, Claude Code on Amazon Bedrock: <https://code.claude.com/docs/en/amazon-bedrock> |
| Recursos não aceitos no `bedrock-runtime` | Anthropic, Claude on Amazon Bedrock: <https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy> |
| Claude Code no Google Cloud Agent Platform, "formerly Vertex AI" | Anthropic, Claude Code on Google Vertex AI: <https://code.claude.com/docs/en/google-vertex-ai> |
| Claude Code no Foundry | Anthropic, Claude Code on Microsoft Foundry: <https://code.claude.com/docs/en/microsoft-foundry> |
| Claude no Foundry: recursos não aceitos | Anthropic, Claude in Microsoft Foundry: <https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry> |

Não confirmado em nenhuma página lida: um rótulo de disponibilidade geral ou de
preview para os serviços Copilot, Codex, Claude, AgentCore e Agent
Runtime; regras de rede do Jules; se o Codex cloud usa um contêiner. As tabelas
de comparação, as perguntas da última seção e o conselho sobre implementações
com GUI são recomendações deste projeto e não têm fonte externa.
