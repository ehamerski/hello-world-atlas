---
source: docs/agentic/tools/github-copilot.md
source_sha: 458129b26b30e2bf091929aac34592bfbaaec321
---
# GitHub Copilot: construa uma implementação Hello World

Este guia mostra como usar o GitHub Copilot para construir uma implementação
Hello World com o [método agêntico](../method.md). O Copilot tem três
superfícies que executam agentes: o editor (VS Code), a linha de comando
(Copilot CLI) e o agente na nuvem no GitHub.com. O exemplo é `python/cli`. A
especificação e os quatro prompts vêm da pasta [`agentic/`](../../../agentic/README.md)
e funcionam sem alterações.

- [Instalação e login](#instalação-e-login)
- [Onde fica o arquivo de instruções](#onde-fica-o-arquivo-de-instruções)
- [Execute a especificação do Hello World](#execute-a-especificação-do-hello-world)
- [Verificação](#verificação)
- [Revisão do diff](#revisão-do-diff)
- [Limites e custos](#limites-e-custos)
- [Situação deste guia](#situação-deste-guia)
- [Fontes](#fontes)

## Instalação e login
Toda superfície exige uma conta do GitHub com um plano do Copilot. O GitHub
nomeia estes planos: Copilot Free, Student, Pro, Pro+, Max, Business e
Enterprise. A experiência na nuvem exige um plano pago.

**Copilot CLI.** O GitHub documenta três comandos de instalação:

```sh
# Any system with Node.js 22 or later
npm install -g @github/copilot

# macOS and Linux
brew install --cask copilot-cli

# Windows
winget install GitHub.Copilot
```

Inicie-o em uma pasta de projeto e faça login com sua conta do GitHub. O login
é feito uma única vez:

```sh
copilot
```

Em seguida, digite `/login` e siga as instruções. Na primeira execução, a CLI
pede que você confirme que os arquivos da pasta são adequados para uso com uma
ferramenta de IA.

**VS Code.** Os agentes são executados na visão Chat e na janela Agents. A
documentação orienta a usar o plano existente do GitHub Copilot, a conta de um
provedor compatível ou uma chave de API. A página lida para este guia não
descreve uma etapa de login. Consulte [a documentação do Copilot no VS Code](https://code.visualstudio.com/docs/copilot/agents/overview).

**Agente na nuvem.** Não exige instalação. Ele é executado no GitHub.com para
repositórios hospedados lá. Não cole um token em um prompt nem em um arquivo do
repositório.

## Onde fica o arquivo de instruções
O Copilot lê vários arquivos. O local depende da superfície.

| Arquivo | Lido por, conforme a documentação |
|---|---|
| `.github/copilot-instructions.md` | Copilot Chat, o agente na nuvem, a revisão de código; o Copilot CLI; o VS Code |
| `.github/instructions/NAME.instructions.md`, com um padrão `applyTo` no cabeçalho | O agente na nuvem e a revisão de código; o Copilot CLI; o VS Code, em sessões do Copilot |
| `AGENTS.md`, em qualquer lugar do repositório | Agentes de IA; o Copilot CLI; o VS Code |
| `CLAUDE.md` ou `GEMINI.md`, um deles na raiz do repositório | Agentes de IA; o Copilot CLI (também `.claude/CLAUDE.md`) |
| `$HOME/.copilot/copilot-instructions.md` | O Copilot CLI, para todos os repositórios |

Como os arquivos se combinam:

- Os arquivos específicos por caminho e os de todo o repositório se aplicam
  juntos quando ambos correspondem.
- Para o `AGENTS.md`, o arquivo mais próximo na árvore de diretórios tem
  precedência.
- As instruções pessoais têm prioridade sobre as do repositório, e estas, sobre
  as da organização. Todos os conjuntos relevantes são enviados ao Copilot;
  portanto, evite conflitos.
- O Copilot CLI combina todos os seus arquivos de instruções e não define uma
  ordem geral entre eles.
- A revisão de código lê as instruções da branch de origem (head) do pull
  request.

O cabeçalho de um arquivo específico por caminho tem este formato:

```markdown
---
applyTo: "**/*.sh"
---
```

Um `.github/copilot-instructions.md` mínimo para este repositório. O mesmo texto
funciona como `AGENTS.md`, que mais ferramentas leem:

```markdown
# Instructions for Copilot

This repository holds Hello World programs. Each one lives in
`languages/<language>/<category>/`.

- Start every new implementation from `docs/templates/impl/`.
- Scripts are POSIX `sh`, start with `set -eu` and follow the script contract
  in `CONTRIBUTING.md`.
- Check an implementation with `scripts/verify-all.sh <language>/<category>`.
- Done means `run.sh --verify` exits on its own and prints `Hello, World!`.
- Do not state a fact (year, designer, command) without a source you read.
- Work only on your own branch. Do not merge and do not push.
```

A documentação afirma que um arquivo para todo o repositório pode ser escrito à
mão ou gerado ao pedir ao agente na nuvem que o crie. Leia um arquivo gerado
antes de mantê-lo.

## Execute a especificação do Hello World
Para o editor e a CLI, trabalhe em um worktree Git separado, de modo que o
agente não possa alterar sua branch:

```sh
git worktree add ../hello-python-cli -b feat/python-cli-agent origin/develop
cd ../hello-python-cli
```

Um worktree novo não tem dependências instaladas. O agente executa a etapa de
instalação nele. Copie o [template de especificação](../../../agentic/spec-template.md)
para um arquivo fora do repositório, por exemplo `~/specs/python-cli.md`, e
preencha a linguagem (`python`), a categoria (`cli`) e os demais campos.

**Copilot CLI, interativo.** Execute `copilot` no worktree. `Shift+Tab`
alterna entre o modo de pergunta e execução e o modo de plano. No modo de
plano, o Copilot faz perguntas e monta um plano antes de escrever código. Cole o
primeiro prompt ([plano](../../../agentic/prompts/01-plan.md)) com seus
marcadores substituídos e leia o plano. Em seguida, cole o prompt de
[implementação](../../../agentic/prompts/02-implement.md) uma vez por tarefa.

**Copilot CLI, não interativo.** `-p` executa um prompt. A documentação mostra
esta forma, com `--allow-tool` indicando o que pode ser executado sem
pergunta:

```sh
copilot -p "Show me this week's commits and summarize them" --allow-tool='shell(git)'
```

Para o prompt de implementação, permita a escrita de arquivos e os comandos de
shell de que a tarefa precisa e negue o que nunca deve ser executado:

```sh
copilot -p "$(cat ~/prompts/02-implement-python-cli.md)" \
  --allow-tool='write' --allow-tool='shell(git)' \
  --deny-tool='shell(git push)' --deny-tool='shell(rm)'
```

`--deny-tool` prevalece sobre `--allow-tool` e `--allow-all-tools`. O GitHub
alerta que `--allow-all-tools` permite que o Copilot execute qualquer comando
que você possa executar, sem perguntar; portanto, não o use aqui. As páginas
lidas não informam como permitir um script como `./install.sh`. Consulte a forma
`shell(...)` na
[referência de comandos da CLI](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference)
antes de adicionar uma.

**Copilot no VS Code.** Abra a pasta do worktree. Inicie um agente na visão Chat
e cole os mesmos prompts. A documentação afirma que os agentes "use a model and
tools to find relevant code, make changes, and run checks" (tradução livre:
"usam um modelo e ferramentas para encontrar código relevante, fazer alterações
e executar verificações") e que você define o objetivo, orienta o trabalho e
revisa os resultados. Uma sessão local é executada em sua máquina.

**Agente na nuvem.** O agente na nuvem trabalha em um repositório e em uma
branch que você escolhe e não usa seu worktree. O GitHub lista estes locais para
iniciar uma tarefa: a página inicial do Copilot, o painel do Copilot em um
arquivo, uma issue ou um pull request, o painel do GitHub e a aba ou o painel
Agents de um repositório. O agente pode pesquisar o repositório, planejar e
implementar em segundo plano. Ele cria uma branch por vez e um pull request por
tarefa. Para que isso funcione, o repositório deve conter a especificação e os
prompts; por isso, envie primeiro seu arquivo de especificação para uma branch.
O GitHub informa que, no GitHub Actions, um arquivo `copilot-setup-steps.yml`
pode pré-instalar dependências antes de o agente começar, de modo que ele possa
compilar e testar. As páginas lidas para este guia não trazem uma receita passo
a passo para a tarefa do Hello World.

O ponto de aprovação (gate) permanece com você. Leia cada resultado antes de iniciar o próximo
prompt.

## Verificação
A verificação é `scripts/verify-all.sh python/cli`. Use o
[prompt de verificação](../../../agentic/prompts/03-verify.md): o agente executa
o script e mostra a saída completa. Leia você mesmo a saída bruta. Não aceite um
resumo.

Na CLI, execute o prompt com `-p` e permita o script, ou execute o script você
mesmo no worktree:

```sh
scripts/verify-all.sh python/cli
```

Para o agente na nuvem, o GitHub afirma que o agente pode executar testes e
linters em seu ambiente. Uma execução na nuvem não equivale ao script em sua
máquina. Depois de baixar a branch, execute o script você mesmo em um worktree.

## Revisão do diff
As páginas lidas nomeiam estes recursos de revisão:

- **Copilot code review.** Um recurso separado que "reviews pull request changes,
  identifies potential issues, and suggests fixes." (tradução livre: "revisa as
  alterações de um pull request, identifica possíveis problemas e sugere
  correções."). Ele lê as instruções da branch de origem (head) do pull
  request.
- **Copilot CLI.** A página lida não nomeia nenhum comando de revisão. Ela mostra
  um prompt como "Check the changes made in PR" (tradução livre: "Verifique as
  alterações feitas no PR") seguido da URL do pull request.

Qualquer que seja a opção, execute a revisão em uma sessão nova, como
orienta [a página de papéis dos agentes](../agents.md), para que o revisor não
compartilhe as suposições do autor. Cole ali o
[prompt de revisão](../../../agentic/prompts/04-review.md). O Copilot oferece
suporte a agentes personalizados; assim, um papel de revisor pode ser um
arquivo; consulte a documentação do GitHub para ver o formato. O GitHub afirma
que os logs não substituem sua própria revisão e seus próprios testes. Leia você
mesmo o diff:

```sh
git diff origin/develop...
```

## Limites e custos
O GitHub publica os planos em sua
[página de planos](https://docs.github.com/en/copilot/get-started/plans). Este
guia não informa números, porque eles mudam. As páginas nomeiam estes tipos de
limite:

- uma franquia mensal de créditos de IA do GitHub em todos os planos, consumida
  pelos tokens processados; assim, um contexto maior ou um nível de raciocínio
  mais alto consome mais
- limites na escolha de modelo: os planos Free e Student têm apenas seleção
  automática de modelo
- um limite mensal de sugestões em linha no plano Free
- para o agente na nuvem, um tempo máximo de execução de 59 minutos para sessões
  baseadas no GitHub Actions, um repositório por tarefa e uma capacidade de
  computação que usa uma franquia mensal da conta, separada dos créditos de IA
- políticas de administrador e controles de gastos em organizações

Uma página mais antiga sobre requisições premium está marcada como "legacy"
(legado); portanto, não a use como referência para os termos atuais.

## Situação deste guia
Verificado em 2026-11-24 na máquina de desenvolvimento do repositório (macOS Intel).

| Etapa | Situação |
|---|---|
| Ler as páginas da CLI, do arquivo de instruções, do agente na nuvem, do VS Code e dos planos | Concluída |
| Instalar o Copilot CLI | Não testada: a ferramenta não está instalada nesta máquina |
| Fazer login com `/login` | Não testada: exige uma conta do GitHub com um plano do Copilot |
| Executar os prompts de plano e de implementação na CLI, de forma interativa e com `-p` | Não testada: exige a ferramenta e uma conta |
| Executar os prompts nos agentes do VS Code | Não testada: exige uma conta e a extensão |
| Iniciar uma tarefa com o agente na nuvem | Não testada: exige um plano pago e um repositório do GitHub |
| Copilot code review | Não testada: exige um plano e um pull request |
| `scripts/verify-all.sh python/cli` | Não testada com esta ferramenta. O script é o mesmo para todas as ferramentas. |

Um teste posterior com uma conta pode alterar esta tabela. Os comandos acima
vêm da documentação do GitHub, não de uma execução.

## Fontes
Todas as páginas foram lidas em 2026-11-24.

| Afirmação | Fonte |
|---|---|
| Arquivos de instruções, `applyTo`, precedência, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, a revisão de código lê a branch de origem (head), geração do arquivo com o agente na nuvem | GitHub, Adding repository custom instructions for GitHub Copilot: <https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions> |
| Arquivos de instruções que o Copilot CLI lê, arquivo em nível de usuário, como eles se combinam | GitHub, Adding custom instructions for GitHub Copilot CLI: <https://docs.github.com/en/copilot/how-tos/copilot-cli/add-custom-instructions> |
| Arquivos de instruções por harness no VS Code, exemplo de caminho com `applyTo` | VS Code, Custom instructions: <https://code.visualstudio.com/docs/copilot/customization/custom-instructions> |
| Comandos de instalação da CLI, Node.js 22, `copilot`, `/login`, solicitação de confiança | GitHub, Getting started with Copilot CLI: <https://docs.github.com/en/copilot/how-tos/copilot-cli/cli-getting-started> |
| Modos interativo e `-p` da CLI, modo de plano com `Shift+Tab`, `--allow-tool`, `--deny-tool`, alerta sobre `--allow-all-tools`, prompt para verificar um pull request, créditos de IA por tokens | GitHub, About GitHub Copilot CLI: <https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli> |
| Onde uma tarefa na nuvem começa, uma branch e um pull request por tarefa, limite de 59 minutos, franquia de computação, revisão de código como recurso separado, plano pago | GitHub, About Copilot cloud agent: <https://docs.github.com/en/copilot/concepts/agents/coding-agent/about-coding-agent> |
| Agentes na visão Chat e na janela Agents, sessões locais e na nuvem, plano existente | VS Code, Agents overview: <https://code.visualstudio.com/docs/copilot/agents/overview> |
| Nomes dos planos, plano Free, créditos de IA, limites de modelo e de preenchimento | GitHub, Plans for GitHub Copilot: <https://docs.github.com/en/copilot/get-started/plans> |
| `copilot-setup-steps.yml` pré-instala dependências no GitHub Actions | GitHub, best practices for Copilot cloud agent: <https://docs.github.com/en/copilot/tutorials/cloud-agent/get-the-best-results> |
