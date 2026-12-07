---
source: docs/agentic/agents.md
source_sha: c94948ad88d103007f125701dc16aa202a5f7da6
---
# Papéis de agentes e arquivos de instruções

O [método agêntico](method.md) tem seis etapas. Esta página diz quem executa
cada etapa. Ela divide o trabalho em quatro papéis (planejador,
implementador, verificador e revisor), diz o que cada papel pode fazer e
mostra onde escrever as instruções para que as principais ferramentas de
programação as encontrem.

- [Por que separar papéis](#por-que-separar-papéis)
- [Os quatro papéis](#os-quatro-papéis)
- [O que cada papel lê e escreve](#o-que-cada-papel-lê-e-escreve)
- [Arquivos de instruções lado a lado](#arquivos-de-instruções-lado-a-lado)
- [Uma estrutura que funciona com todas as ferramentas](#uma-estrutura-que-funciona-com-todas-as-ferramentas)
- [Um exemplo de arquivo de papel](#um-exemplo-de-arquivo-de-papel)
- [Fontes](#fontes)

## Por que separar papéis
Um papel é um conjunto de instruções, um conjunto de ações permitidas e um
conjunto de arquivos a ler. Um único agente pode exercer os quatro papéis um
após o outro, ou quatro agentes podem exercer um papel cada. O que importa é
que os papéis permaneçam separados, por duas razões:

- **Um revisor que não escreveu o código tem menos probabilidade de
  compartilhar os pontos cegos de quem o escreveu.** A Anthropic recomenda
  usar um subagente para revisar o diff em relação ao arquivo de
  especificação, e a OpenAI descreve `/review` como uma forma de revisar
  alterações.
- **Cada papel precisa de menos permissões do que um único agente que faz
  tudo.** Um planejador precisa ler, não escrever; um revisor precisa ler e
  executar, não editar.

Um papel não é um recurso de produto. É uma forma de escrever as instruções.
Uma pessoa continua sendo o ponto de aprovação (gate) após cada etapa, como
na página do método.

## Os quatro papéis
| Papel | Etapa do método | Função | Pode | Não pode |
|---|---|---|---|---|
| **Planejador** | 2. Plano, 3. Tarefas | Lê a especificação e o repositório, propõe o plano e o divide em tarefas pequenas, cada uma com uma condição de conclusão ("done when") | Ler qualquer arquivo; executar comandos somente de leitura; escrever o arquivo do plano | Alterar código, scripts ou documentos do produto |
| **Implementador** | 4. Implementação | Executa uma tarefa em seu próprio worktree do Git, partindo dos modelos, e faz commit após cada parte concluída | Criar e editar os arquivos que a tarefa lista; executar os scripts da própria implementação; fazer commit em sua própria branch | Tocar arquivos fora da tarefa; alterar o plano ou a especificação; integrar (merge); fazer push para uma branch compartilhada; afirmar que a tarefa está concluída |
| **Verificador** | 5. Verificação | Executa o script de verificação e relata a saída exata dele | Executar `scripts/verify-all.sh` para a única implementação da tarefa; ler logs | Editar qualquer arquivo para fazer uma verificação passar; ignorar ou reescrever uma verificação que falha |
| **Revisor** | 6. Revisão | Compara o diff com a especificação em uma sessão nova e lista as lacunas | Ler o diff, a especificação e as fontes citadas; executar comandos somente de leitura | Editar o código que revisa; aprovar o próprio trabalho |

O verificador é um papel, mas o trabalho dele é feito por um script. O
agente nesse papel apenas inicia o script e copia o que ele imprimiu; assim,
o resultado não depende da opinião do agente (veja
[Por que a etapa de verificação é um script](method.md#why-the-verification-step-is-a-script)).

A coluna "Não pode" é o que a instrução diz. Uma instrução é um conselho que
o modelo pode ignorar. A Anthropic afirma que as regras que o programa deve
aplicar sempre pertencem a configurações determinísticas (hooks, regras de
permissão, sandbox), não ao prompt. Para um papel como o de revisor,
restrinja também as ferramentas, em vez de apenas pedir: o exemplo
[abaixo](#um-exemplo-de-arquivo-de-papel) lista somente ferramentas de
leitura.

## O que cada papel lê e escreve
| Papel | Lê | Escreve |
|---|---|---|
| Planejador | A especificação; o arquivo de instruções; [`docs/templates/impl/`](../templates/impl/README.md); as implementações existentes da mesma categoria | O plano e a lista de tarefas |
| Implementador | Uma tarefa; o arquivo de instruções; `scripts/common.sh`; os modelos | Os arquivos da tarefa, em sua própria branch |
| Verificador | A condição de aceitação da tarefa; a saída de `run.sh --verify` | Um relatório que contém o comando e a saída dele |
| Revisor | A especificação; o diff; as fontes que o diff cita | Uma lista de lacunas ou a aprovação |

Os quatro leem o mesmo arquivo de instruções. Ele contém o que nenhum deles
consegue deduzir sozinho: os comandos para compilar e conferir e as regras
do repositório.

## Arquivos de instruções lado a lado
Cada ferramenta lê o próprio nome de arquivo. Os fatos desta tabela vêm da
documentação de cada fornecedor (veja [Fontes](#fontes)).

| Ferramenta | Arquivo e local | Como vários arquivos se combinam |
|---|---|---|
| Claude Code | `CLAUDE.md` na raiz do projeto ou em `.claude/`; `~/.claude/CLAUDE.md` para todos os projetos; `CLAUDE.local.md` para anotações privadas; `.claude/rules/` para regras restritas a parte do código | Todos os arquivos encontrados do diretório de trabalho para cima são concatenados; os arquivos em subpastas são carregados sob demanda. A documentação também diz que o Claude Code pode ler `AGENTS.md` |
| GitHub Copilot | `.github/copilot-instructions.md` para o repositório; `.github/instructions/*.instructions.md` com um padrão `applyTo` para alguns caminhos; `AGENTS.md` em qualquer lugar do repositório; um único `CLAUDE.md` ou `GEMINI.md` na raiz | Os conjuntos de todo o repositório e de caminhos específicos são ambos usados; o `AGENTS.md` mais próximo prevalece; as instruções pessoais têm precedência sobre as do repositório, que têm precedência sobre as da organização |
| OpenAI Codex | `AGENTS.md`, ou `AGENTS.override.md`, em `~/.codex` e da raiz do projeto para baixo | Concatenados da raiz até a pasta atual, de modo que os arquivos mais próximos vêm depois e substituem os mais amplos; o tamanho combinado tem um limite padrão de 32 KiB |
| Gemini CLI | `GEMINI.md` em `~/.gemini/`, na pasta do projeto e em seus pais, e em subpastas; a configuração `context.fileName` pode acrescentar outros nomes, como `AGENTS.md` | Todos os arquivos encontrados são concatenados e enviados com cada prompt |
| A convenção `AGENTS.md` | `AGENTS.md` na raiz do repositório e em subpastas | O arquivo mais próximo na árvore prevalece; o que o usuário digita no chat se sobrepõe a tudo |

Dois pontos decorrem da tabela:

- **`AGENTS.md` é o único arquivo que a maioria das ferramentas lê.** O site
  agents.md lista Codex, Cursor, Gemini CLI e o agente de programação do
  Copilot entre as ferramentas que o suportam, e a documentação do Copilot
  e do Claude Code descreve a leitura dele. O site descreve o
  formato como um "README for agents" (tradução livre: "README para
  agentes"), sob a custódia da Agentic AI Foundation, da Linux Foundation.
- **As ferramentas diferem nos detalhes.** Algumas combinam todos os
  arquivos, e outras deixam o arquivo mais próximo prevalecer. Não dependa da
  ordem em que os arquivos são carregados. Coloque cada regra em um único
  lugar.

## Uma estrutura que funciona com todas as ferramentas
Esta estrutura é uma recomendação deste projeto, não um padrão de
fornecedor. Ela mantém uma única fonte de verdade e permite que cada
ferramenta a encontre.

```text
AGENTS.md                      # shared rules for every tool: commands, script contract, limits
CLAUDE.md                      # one line that points to AGENTS.md, plus any Claude Code only notes
.github/copilot-instructions.md  # optional: a short pointer, only if Copilot needs it
agentic/
  spec-template.md             # the inputs (step 1)
  prompts/                     # one prompt per role: plan, implement, verify, review
docs/templates/impl/           # the files an implementation starts from
scripts/verify-all.sh          # the check that the verifier role runs
```

Regras para o arquivo de instruções:

1. **Mantenha-o curto.** A Anthropic e a OpenAI aconselham que um arquivo
   curto e preciso é mais útil do que um longo, cheio de regras vagas, porque
   ele é carregado em todas as sessões.
2. **Escreva o que o agente não consegue deduzir.** Os comandos exatos de
   compilação, teste e verificação, a estrutura do repositório e as regras
   que diferem das usuais. Não copie o que o código já mostra.
3. **Diga o que significa estar concluído.** Para este repositório:
   `run.sh --verify` termina por conta própria e imprime `Hello, World!`.
4. **Aponte para o contrato dos scripts e para os modelos; não os repita.**
   Uma cópia fica desatualizada.
5. **Passe os procedimentos repetidos para skills** e mantenha as regras
   rígidas em configurações que a ferramenta aplica.
6. **Não coloque segredos nem dados pessoais em um arquivo de instruções.**
   O arquivo sofre commit e é lido por todas as sessões.

## Um exemplo de arquivo de papel
O Claude Code lê um papel de um arquivo Markdown em `.claude/agents/`. O
arquivo tem um frontmatter YAML (`name` e `description` são obrigatórios;
`tools` e `model` são opcionais) e um corpo que se torna o prompt de
sistema. Este revisor pode ler e pesquisar, mas não pode editar, porque
Write e Edit não estão em `tools`.

```markdown
---
name: reviewer
description: Reviews a diff against the spec. Use after an implementation is verified.
tools: Read, Glob, Grep, Bash
model: sonnet
---

You review a change against the spec. You do not edit files.
1. Read the spec and the diff.
2. For every requirement in the spec, say met or not met, with the file and line.
3. Check that each fact (year, designer, command) cites a source.
4. Run `scripts/check-language.sh` for the language and report its output.
5. Report gaps that affect correctness first. Say "approved" only if there are none.
```

A ferramenta `Bash` está na lista para que o revisor possa executar a
verificação da etapa 4, mas um shell também pode gravar arquivos. Para
impedir isso, adicione também uma regra de permissão ou um hook; o prompt
sozinho não o impõe.

Outras ferramentas têm formatos próprios para a mesma ideia: o Copilot tem
agentes personalizados. Consulte a documentação
de cada ferramenta para ver o formato.

## Fontes
Todas as páginas foram lidas em 2026-11-24. As notas de pesquisa ficam com
os mantenedores; cada linha nomeia a própria página.

| Afirmação | Fonte |
|---|---|
| Arquivos de subagente: local, campos do frontmatter, prompt de sistema no corpo, lista `tools`, exemplo com `Read, Grep, Glob` | Anthropic, Create custom subagents: <https://code.claude.com/docs/en/sub-agents.md> |
| Locais e escopos do `CLAUDE.md`, concatenação, `.claude/rules/`, leitura de `AGENTS.md`, hooks para imposição | Anthropic, How Claude remembers your project: <https://code.claude.com/docs/en/memory> |
| Revisão em relação à especificação com um subagente; `CLAUDE.md` curto; hooks versus prompts | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |
| Arquivos de instruções do Copilot, `applyTo`, precedência | GitHub, Adding repository custom instructions for GitHub Copilot: <https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions> |
| Descoberta de `AGENTS.md` e `AGENTS.override.md` no Codex, limite de 32 KiB; `AGENTS.md` curto; `/review` | OpenAI, Custom instructions with AGENTS.md: <https://learn.chatgpt.com/docs/agent-configuration/agents-md> e Codex best practices: <https://learn.chatgpt.com/guides/best-practices.md> |
| Ordem de carregamento de `GEMINI.md` e `context.fileName` | Google, Gemini CLI, GEMINI.md files: <https://google-gemini.github.io/gemini-cli/docs/cli/gemini-md.html> |
| Formato do `AGENTS.md`, o arquivo mais próximo prevalece, ferramentas compatíveis, custódia | agents.md: <https://agents.md> |

A divisão de papéis, as listas "pode" e "não pode" e a estrutura de pastas
são recomendações deste projeto e não têm fonte externa.
