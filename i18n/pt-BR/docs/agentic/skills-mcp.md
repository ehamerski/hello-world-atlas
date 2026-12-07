---
source: docs/agentic/skills-mcp.md
source_sha: da0ca75e70d3b2f54cf6fe601d3cf0fb82f2ab71
---
# Skills e servidores MCP

Um agente de programação fica mais útil quando tem dois tipos de extras: as
**skills**, que lhe ensinam um procedimento, e os **servidores MCP**, que lhe
dão ferramentas e dados. Esta página explica o que cada um é, mostra uma skill
funcional deste repositório, indica onde encontrar skills e servidores e lista
as verificações a fazer antes de confiar em um deles. Ela termina com uma breve
nota sobre o protocolo Agent2Agent (A2A), que resolve um problema diferente.

- [Skills, MCP e A2A em uma tabela](#skills-mcp-e-a2a-em-uma-tabela)
- [Escreva uma skill](#escreva-uma-skill)
- [A skill de exemplo](#a-skill-de-exemplo)
- [Use um servidor MCP](#use-um-servidor-mcp)
- [Encontre skills e servidores](#encontre-skills-e-servidores)
- [Avalie uma skill ou um servidor antes de usá-lo](#avalie-uma-skill-ou-um-servidor-antes-de-usá-lo)
- [A2A: agentes que conversam com agentes](#a2a-agentes-que-conversam-com-agentes)
- [Fontes](#fontes)

## Skills, MCP e A2A em uma tabela
| | Skill | Servidor MCP | Agente A2A |
|---|---|---|---|
| O que oferece ao agente | Um procedimento: instruções e, opcionalmente, scripts e arquivos de referência | Ferramentas, dados (resources) e templates de prompt, chamados por meio de um protocolo | Outro agente que executa uma tarefa e devolve o resultado |
| Forma | Uma pasta com um arquivo `SKILL.md` | Um programa (processo local ou serviço remoto) que fala JSON-RPC 2.0 | Um agente remoto que publica um Agent Card |
| Quem executa o trabalho | O próprio agente, seguindo o texto | O servidor | O outro agente |
| Use quando | Um procedimento se repete e o modelo precisa de suas regras | O agente precisa de algo que não alcança, como um rastreador de issues ou um banco de dados | Você quer que um agente separado, possivelmente construído por outra pessoa, assuma uma tarefa |

Para este repositório, a divisão é simples. O procedimento *como construir um
Hello World aqui* é uma skill. Um servidor só é útil se a tarefa precisa de algo
fora do repositório, como uma busca em documentação. O
[método agêntico](method.md) não precisa de nenhum dos dois; ambos são
auxiliares opcionais.

## Escreva uma skill
Uma skill é uma pasta. O arquivo `SKILL.md` dentro dela tem um frontmatter YAML e
um corpo em Markdown. O Agent Skills é um formato aberto desenvolvido
inicialmente pela Anthropic; os documentos do Claude Code, do GitHub Copilot, do
Gemini CLI descrevem suas skills como seguindo esse formato, e o
Codex usa o mesmo layout de `SKILL.md`.

```text
new-hello-world/
├── SKILL.md       required: frontmatter and instructions
├── scripts/       optional: code the agent can run
├── references/    optional: longer notes, loaded when needed
└── assets/        optional: templates and other files
```

**Frontmatter.** O formato aberto exige dois campos:

| Campo | Regra no formato aberto |
|---|---|
| `name` | De 1 a 64 caracteres; letras minúsculas, dígitos e hifens; sem hífen no início, no fim ou duplo; deve corresponder ao nome da pasta |
| `description` | De 1 a 1024 caracteres; diga o que a skill faz *e* quando usá-la |

`license`, `compatibility`, `metadata` e `allowed-tools` são opcionais. O
formato marca `allowed-tools` como experimental. O Claude Code acrescenta mais
campos, como `disable-model-invocation` para etapas com efeitos colaterais, e
ignora um campo que não conhece. Ferramentas que importam skills podem rejeitar
campos extras; portanto, mantenha-se nos campos abertos quando quiser que uma
skill funcione em qualquer lugar.

**Escreva a descrição para o modelo.** O agente lê o nome e a descrição de toda
skill no início e carrega o restante somente quando a tarefa corresponde. Uma
descrição vaga como "Helps with files" nunca corresponde. Nomeie a tarefa e as
palavras que um usuário digitaria. O Claude Code exibe os sinais de menor e de
maior em uma descrição como `&lt;` e `&gt;`; portanto, use colchetes para os
marcadores.

**Mantenha o corpo curto.** O formato recomenda um `SKILL.md` com menos de 500
linhas e cerca de 5.000 tokens. Mova o material de referência longo para
arquivos em `references/` e diga no `SKILL.md` *quando* ler cada um. Mantenha as
referências a arquivos em um único nível de profundidade.

**Acrescente apenas o que o agente erraria.** O guia de autoria pergunta, para
cada linha: o agente erraria isso sem ela? Se não, corte a linha. Dois padrões
que ele recomenda são uma seção "Gotchas" e um laço de validação (executar uma
verificação, corrigir, executar de novo). O exemplo abaixo usa os dois.

**Onde ela fica.** O Claude Code carrega uma skill de projeto de
`.claude/skills/<name>/SKILL.md` e uma skill pessoal de
`~/.claude/skills/<name>/SKILL.md`. O Copilot lê `.github/skills`,
`.claude/skills` ou `.agents/skills`. O Gemini CLI lê `.gemini/skills/` ou
`.agents/skills/`. O Codex
examina `.agents/skills`. A pasta `.agents/skills/` é, portanto, o local que
mais ferramentas compartilham; consulte a página de sua ferramenta para ver a
regra atual.

## A skill de exemplo
Este repositório inclui uma skill funcional:
[`agentic/skills/new-hello-world/`](../../agentic/skills/new-hello-world/SKILL.md).
Ela transforma a [especificação e os prompts](../../agentic/README.md) em um
único procedimento reutilizável: ler a especificação, copiar os templates,
registrar a pasta e, em seguida, executar as verificações e relatar a saída do
`verify-all.sh`.

Para experimentá-la no Claude Code, copie a pasta para sua cópia de trabalho:

```sh
mkdir -p .claude/skills
cp -R agentic/skills/new-hello-world .claude/skills/
```

Em seguida, inicie o Claude Code nessa pasta e peça uma nova implementação, ou
digite `/new-hello-world`. Para outra ferramenta, copie a pasta para o caminho
da lista acima.

O que o exemplo mostra:

- **Uma descrição com a tarefa e o gatilho.** Ela diz o que a skill cria e
  quando usá-la.
- **Uma linha de "pronto quando" que nomeia uma verificação.** O agente deve
  colar a saída do `verify-all.sh`; ele não pode dar o trabalho por concluído
  apenas pela própria palavra. É a mesma regra do
  [método](method.md#why-the-verification-step-is-a-script).
- **Uma seção "Gotchas"** com as armadilhas que este repositório já enfrentou:
  verificadores em paralelo que colidem na porta 8080, `zsh` e Node, e um
  worktree novo que não tem dependências.
- **Nenhum campo `allowed-tools`.** A skill não concede a si mesma nenhuma
  permissão. Suas configurações de permissão decidem o que o agente pode
  executar.

Como isso foi testado: a pasta da skill foi copiada para um projeto temporário e
pediu-se ao Claude Code (executado com `claude -p`) que a listasse. Ele listou a
skill com a descrição acima, o que prova que o arquivo é encontrado e que seu
frontmatter é interpretado. O procedimento completo da skill não foi executado
de ponta a ponta para esta página, e ela não foi testada no Copilot, no Codex
nem no Gemini CLI.

## Use um servidor MCP
O Model Context Protocol (MCP) é um protocolo aberto que conecta uma aplicação
de LLM a ferramentas e dados externos. Um servidor oferece três tipos de
recurso: *tools* (ações), *resources* (dados) e *prompts* (templates). O lado
cliente do protocolo também pode pedir informações ao usuário. As mensagens são
JSON-RPC 2.0. Um servidor é executado como um programa que o cliente inicia e
com o qual conversa pela entrada e saída padrão (`stdio`) ou como um serviço web
sobre Streamable HTTP.

No Claude Code, você adiciona um servidor com um único comando, e a flag
`--transport` escolhe o tipo:

```sh
# A remote server over HTTP (the page says SSE is deprecated)
claude mcp add --transport http <name> <url>

# A local server, started by Claude Code; "--" separates Claude's options
# from the command that runs the server
claude mcp add --transport stdio <name> -- <command> [args...]

claude mcp list      # show the servers
claude mcp remove <name>
```

O Claude Code tem três escopos. O escopo *local* (o padrão) e o escopo *user*
são privados e ficam armazenados em `~/.claude.json`. O escopo *project* fica
armazenado em um arquivo `.mcp.json` na raiz do projeto e, por isso, é
compartilhado por meio do controle de versão. Outras ferramentas têm seus
próprios comandos e arquivos; consulte a documentação da ferramenta.

Lembre-se de que uma revisão do protocolo pode mudar o funcionamento dos
servidores. A revisão de 2026-07-28, que o site da especificação rotula como a
mais recente, remove o handshake `initialize` e as sessões no nível do
protocolo que as revisões anteriores usavam. Um SDK adota uma nova revisão em
seu próprio ritmo; portanto, confira a revisão que seu SDK e sua ferramenta
aceitam.

## Encontre skills e servidores
Comece pelas fontes oficiais. Elas são pequenas e são as únicas cujos
mantenedores você consegue identificar.

| Onde | O que você encontra | O que saber |
|---|---|---|
| [MCP Registry](https://registry.modelcontextprotocol.io) | Metadados de servidores publicamente disponíveis: nome, onde está o pacote ou a URL remota, como executá-lo | A documentação o chama de preview; "breaking changes or data resets may occur" (tradução livre: "podem ocorrer alterações incompatíveis ou redefinições de dados"). Ele guarda metadados, não código |
| [`modelcontextprotocol/servers`](https://github.com/modelcontextprotocol/servers) | Os servidores de referência (por exemplo Fetch, Filesystem, Git, Memory, Time) e links para servidores da comunidade | O README os chama de "reference implementations" (tradução livre: "implementações de referência") e "educational examples" (tradução livre: "exemplos educacionais"), e não de soluções prontas para produção. Os servidores para GitHub, Slack, PostgreSQL e outros foram movidos para um arquivo |
| [Página de SDKs do MCP](https://modelcontextprotocol.io/docs/sdk) | Os SDKs oficiais, para escrever seu próprio servidor | TypeScript, Python, C#, Go, Rust e Ruby são Tier 1; confira os níveis dos demais |
| [agentskills.io](https://agentskills.io/home) | A especificação e a documentação das skills | Documenta o formato; não é uma loja de skills |
| A documentação da sua própria ferramenta | Skills e servidores que o fornecedor aceita | Claude Code, Copilot, Codex e Gemini CLI documentam, cada um, sua própria lista |
| Repositórios públicos | Skills e servidores da comunidade | Trate como código não revisado (próxima seção) |

Ao pesquisar em um repositório público, prefira um que tenha licença clara,
commits recentes, um mantenedor identificado e um README que diga o que o
servidor faz e de quais permissões precisa.

## Avalie uma skill ou um servidor antes de usá-lo
Uma skill é um texto que o agente segue e pode incluir scripts que o agente
executa. Um servidor é um programa executado em sua máquina ou um serviço que
recebe seus dados. Qualquer um dos dois pode causar dano, por engano ou de
propósito. A documentação do Claude Code, da Anthropic, diz: "Verify you trust
each server before connecting it. Servers that fetch external content can expose
you to prompt injection risk." (tradução livre: "Verifique se você confia em
cada servidor antes de conectá-lo. Servidores que buscam conteúdo externo podem
expô-lo ao risco de injeção de prompt."). Use esta lista de verificação antes de
adicionar um.

1. **Origem.** Quem o escreveu? O repositório é oficial, ou uma pessoa ou
   empresa que você consegue identificar o mantém? Um nome que parece o de um
   repositório oficial não é prova; siga o link a partir da página do próprio
   fornecedor.
2. **Leia tudo.** Leia o `SKILL.md` e todos os arquivos em `scripts/`. Para um
   servidor, leia o que cada ferramenta faz e quais comandos a etapa de
   instalação executa. Um `SKILL.md` pode dizer ao agente que execute um
   comando; um script pode fazer tudo o que sua conta de usuário pode fazer.
3. **Permissões.** Liste o que ele teria permissão de fazer: arquivos que lê ou
   escreve, comandos que executa, hosts de rede que chama. Conceda o mínimo que
   funcione. Confira o campo `allowed-tools` de uma skill. A documentação do
   Claude Code alerta que "a skill can grant itself broad tool access"
   (tradução livre: "uma skill pode conceder a si mesma amplo acesso a
   ferramentas") e diz para revisar o `allowed-tools` das skills registradas em
   um repositório antes de executar o Claude Code nele.
4. **Servidores com escopo de projeto.** Um arquivo `.mcp.json` em um
   repositório clonado inicia programas. O Claude Code pede aprovação em sessões
   interativas antes de usar um servidor desse tipo. Leia o arquivo antes de
   aprovar; não aprove por hábito.
5. **Credenciais.** Nunca escreva um segredo em um prompt, em um `SKILL.md` nem
   em um `.mcp.json` versionado. Para um servidor `stdio`, a especificação de
   autorização do MCP diz para obter as credenciais do ambiente. Use uma
   variável de ambiente que não seja versionada. Use um token com o menor
   escopo possível e uma data de expiração.
6. **Conteúdo não confiável.** O que uma ferramenta devolve é dado, não
   instrução. Uma página web, uma issue ou um arquivo que um servidor busca pode
   conter texto escrito para direcionar o agente. Mantenha uma pessoa no
   circuito para qualquer ação que escreva, envie ou exclua.
7. **Teste primeiro em um local seguro.** Use um repositório descartável ou um
   worktree sem credenciais e leia o diff depois.
8. **Fixe e reverifique.** Fixe a versão que você revisou. Um servidor ou uma
   skill que você atualiza precisa ser revisado de novo.

Nada disso elimina o risco. Apenas o reduz, e a decisão final é sua.

## A2A: agentes que conversam com agentes
O MCP conecta um agente a ferramentas e dados. O protocolo Agent2Agent (A2A)
conecta um agente a *outros agentes*. O projeto o descreve como "an open
protocol enabling communication and interoperability between opaque agentic
applications" (tradução livre: "um protocolo aberto que permite a comunicação e
a interoperabilidade entre aplicações agênticas opacas"); opaco significa que o
chamador não vê a memória, as ferramentas nem o código do outro agente.

As ideias principais:

- **Agent Card.** Um arquivo JSON que diz quem é o agente, o que ele pode fazer,
  onde fica seu endpoint e como fazer login. Por convenção, ele é servido em
  `/.well-known/agent-card.json` no domínio do agente.
- **Task.** Uma unidade de trabalho com um identificador e um ciclo de vida. Um
  cliente envia uma mensagem, e o agente remoto responde com uma mensagem ou uma
  tarefa e seus **artifacts**, que são as saídas.
- **Bindings.** A especificação define JSON-RPC, gRPC e HTTP+JSON/REST.

No momento da leitura, o site do projeto indica a versão 1.0.0 como a mais
recente publicada da especificação, e a versão mais recente do repositório é a
v1.0.1 (28 de maio de 2026). Existem SDKs oficiais para Python, Go, Java,
JavaScript, C# e Rust. O próprio projeto diz que ingressou na Agentic AI
Foundation, um projeto da Linux Foundation, e lista os frameworks que o aceitam;
essas são declarações do próprio projeto.

Para este repositório, o A2A não é necessário para construir um Hello World. Ele
importa quando o planejador, o implementador e o verificador são executados como
serviços separados, possivelmente de fornecedores diferentes. Esta página não
inclui um exemplo de A2A, e nenhum foi executado.

## Fontes
Todas as páginas foram lidas em 2026-11-24. As notas de pesquisa ficam com os
mantenedores; cada linha nomeia a própria página.

| Afirmação | Fonte |
|---|---|
| Agent Skills: formato aberto, pasta com `SKILL.md`, `scripts/`, `references/`, `assets/`, origem na Anthropic | agentskills.io, Overview: <https://agentskills.io/home> |
| Campos e limites do frontmatter, `allowed-tools` experimental, 500 linhas, referências a arquivos em um nível | agentskills.io, Specification: <https://agentskills.io/specification> |
| Autoria: acrescentar o que falta ao agente, gotchas, laços de validação, menos de 500 linhas e 5.000 tokens | agentskills.io, Best practices: <https://agentskills.io/skill-creation/best-practices> |
| Locais de skills do Claude Code, campos extras, exibição de `&lt;`, alerta sobre `allowed-tools` | Anthropic, Extend Claude with skills: <https://code.claude.com/docs/en/skills> |
| Skills do Codex e `.agents/skills` | OpenAI, Agent Skills: <https://developers.openai.com/codex/skills> |
| Pastas de skills do Copilot e "open standard" | GitHub, About agent skills: <https://docs.github.com/en/copilot/concepts/agents/about-agent-skills> |
| Pastas de skills do Gemini CLI, "based on the Agent Skills open standard" | Google, Gemini CLI skills: <https://geminicli.com/docs/cli/skills/> |
| Visão geral do MCP, recursos, JSON-RPC, revisão 2026-07-28 rotulada como mais recente | MCP, Specification: <https://modelcontextprotocol.io/specification/latest> |
| `stdio` e Streamable HTTP | MCP, Transports: <https://modelcontextprotocol.io/specification/latest/basic/transports> |
| A revisão 2026-07-28 remove as sessões e o handshake `initialize` | MCP, Changelog: <https://modelcontextprotocol.io/specification/2026-07-28/changelog> |
| Servidores `stdio` obtêm credenciais do ambiente | MCP, Authorization: <https://modelcontextprotocol.io/specification/latest/basic/authorization> |
| Lista de SDKs e níveis | MCP, SDKs: <https://modelcontextprotocol.io/docs/sdk> |
| Registry em preview, somente metadados | MCP, Registry about: <https://modelcontextprotocol.io/registry/about> |
| Servidores de referência, "educational examples", servidores arquivados | README de modelcontextprotocol/servers: <https://github.com/modelcontextprotocol/servers> |
| Formas de `claude mcp add`, escopos, `.mcp.json`, alerta de confiança, aprovação de servidor de projeto | Anthropic, Connect Claude Code to tools via MCP: <https://code.claude.com/docs/en/mcp> |
| Finalidade do A2A, Agent Card, tasks, bindings, versão 1.0.0 | A2A Protocol: <https://a2a-protocol.org/latest/> e <https://a2a-protocol.org/latest/specification/> |
| Local do Agent Card | A2A, Agent discovery: <https://a2a-protocol.org/latest/topics/agent-discovery/> |
| Versão v1.0.1 em 2026-05-28 | Releases de a2aproject/A2A: <https://api.github.com/repos/a2aproject/A2A/releases> |
| SDKs oficiais do A2A | A2A, SDKs: <https://a2a-protocol.org/latest/sdk/> |
| O A2A ingressou na Agentic AI Foundation (declaração do próprio projeto) | Blog do A2A, 2026-08-27: <https://a2a-protocol.org/latest/blog/2026/08/27/a-new-chapter-for-a2a-joining-the-agentic-ai-foundation/> |

A tabela de comparação, a ordem da lista de verificação e o conselho sobre a
skill de exemplo são recomendações deste projeto e não têm fonte externa.
