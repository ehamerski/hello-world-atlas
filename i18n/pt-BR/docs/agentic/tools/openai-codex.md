---
source: docs/agentic/tools/openai-codex.md
source_sha: 3ae28728b727428433c1c561a2198c95459fa168
---
# OpenAI Codex: construa uma implementação Hello World

Este guia mostra como usar o OpenAI Codex (o agente de linha de comando,
`codex`) para construir uma implementação Hello World com o
[método agêntico](../method.md). O exemplo é `python/cli`. A especificação e os
quatro prompts vêm da pasta [`agentic/`](../../../agentic/README.md) e funcionam
sem alterações.

- [Instalação e login](#instalação-e-login)
- [Onde fica o arquivo de instruções](#onde-fica-o-arquivo-de-instruções)
- [Execute a especificação do Hello World](#execute-a-especificação-do-hello-world)
- [Verificação](#verificação)
- [Revisão do diff](#revisão-do-diff)
- [Limites e custos](#limites-e-custos)
- [Situação deste guia](#situação-deste-guia)
- [Fontes](#fontes)

## Instalação e login
A OpenAI documenta três comandos para instalar a ferramenta de linha de comando e um instalador para Windows:

```sh
# macOS and Linux
curl -fsSL https://chatgpt.com/codex/install.sh | sh

# Any system with Node.js
npm install -g @openai/codex

# Homebrew
brew install --cask codex
```

O Windows tem seu próprio instalador em PowerShell; consulte o README no
[repositório openai/codex](https://github.com/openai/codex). O repositório usa a
licença Apache-2.0.

Inicie a ferramenta a partir de uma pasta de projeto:

```sh
codex
```

A primeira execução pede que você faça login. A OpenAI recomenda "Sign in with
ChatGPT" para os planos Plus, Pro, Business, educacionais e corporativos. Uma
chave de API também funciona, mas exige uma configuração adicional, descrita na
[página de autenticação](https://developers.openai.com/codex/auth). Não cole uma
chave nem um token em um prompt nem em um arquivo do repositório.

## Onde fica o arquivo de instruções
O Codex lê o `AGENTS.md`. As páginas lidas para este guia não nomeiam nenhum
outro arquivo de instruções.

| Onde | Arquivos, na ordem em que o Codex os verifica |
|---|---|
| Global: `~/.codex` (ou a pasta em `CODEX_HOME`) | `AGENTS.override.md`, caso contrário `AGENTS.md`; o primeiro arquivo não vazio é usado |
| Projeto: da raiz do projeto (em geral a raiz do Git) até a pasta atual | Em cada pasta, `AGENTS.override.md`, depois `AGENTS.md`, depois os nomes em `project_doc_fallback_filenames`; no máximo um arquivo por pasta |

O Codex junta os arquivos da raiz para baixo. Os arquivos mais próximos da pasta
atual vêm depois e substituem as orientações anteriores. O tamanho combinado tem
um limite, `project_doc_max_bytes`, que é de 32 KiB por padrão. Mantenha o
arquivo curto.

Um `AGENTS.md` mínimo para este repositório:

```markdown
# Instructions for agents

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

Para verificar o que o Codex carregou, pergunte a ele. A OpenAI documenta este
comando:

```sh
codex --ask-for-approval never "Summarize the current instructions."
```

Dentro de uma sessão, `/init` pede que o Codex escreva um `AGENTS.md` para você.
Leia o que ele escrever antes de mantê-lo.

## Execute a especificação do Hello World
Trabalhe em um worktree Git separado, de modo que o agente não possa alterar sua
branch:

```sh
git worktree add ../hello-python-cli -b feat/python-cli-agent origin/develop
cd ../hello-python-cli
```

Um worktree novo não tem dependências instaladas. O agente executa a etapa de
instalação nele. Em seguida, copie o
[template de especificação](../../../agentic/spec-template.md) para um arquivo
fora do repositório, por exemplo `~/specs/python-cli.md`, e preencha a linguagem
(`python`), a categoria (`cli`) e os demais campos.

**Interativo.** Inicie `codex` no worktree. Cole o primeiro prompt
([plano](../../../agentic/prompts/01-plan.md)) com seus marcadores substituídos.
Leia o plano e aprove-o. Em seguida, cole o prompt de
[implementação](../../../agentic/prompts/02-implement.md) uma vez por tarefa.
Use `/permissions` para escolher o que o Codex pode fazer sem perguntar. A
OpenAI afirma que uma pasta Git começa com a predefinição "Auto": o Codex edita
arquivos no workspace e pergunta antes de ir além disso.

Também é possível passar um prompt na linha de comando para iniciar uma sessão
com ele:

```sh
codex "$(cat ~/prompts/01-plan-python-cli.md)"
```

**Não interativo.** `codex exec` executa um prompt e termina:

```sh
codex exec "$(cat ~/prompts/01-plan-python-cli.md)"
codex exec --sandbox workspace-write "$(cat ~/prompts/02-implement-python-cli.md)"
```

Por padrão, `codex exec` é executado em um sandbox somente leitura, o que serve
ao prompt de plano. O prompt de implementação precisa de
`--sandbox workspace-write` para poder escrever arquivos. O acesso à rede fica
desativado por padrão nesse modo. Use `--sandbox danger-full-access` somente em
um ambiente controlado. A mensagem final vai para a saída padrão e o progresso
vai para o erro padrão. `codex exec` reutiliza o login salvo. Não defina
`CODEX_API_KEY` para um job inteiro que executa código do repositório.

O ponto de aprovação (gate) permanece com você. Leia cada resultado antes de iniciar o próximo
prompt.

## Verificação
A verificação é `scripts/verify-all.sh python/cli`. Use o
[prompt de verificação](../../../agentic/prompts/03-verify.md): o agente executa
o script e mostra a saída completa. Leia você mesmo a saída bruta. Não aceite um
resumo.

```sh
codex exec --sandbox workspace-write "$(cat ~/prompts/03-verify-python-cli.md)"
```

Ou execute o script você mesmo no worktree:

```sh
scripts/verify-all.sh python/cli
```

## Revisão do diff
O Codex tem um recurso de revisão. Em uma sessão, digite `/review`. A OpenAI diz
que o Codex então "starts a dedicated reviewer that reads the selected diff and
reports prioritized, actionable findings without changing your working tree."
(tradução livre: "inicia um revisor dedicado que lê o diff selecionado e relata
achados priorizados e acionáveis sem alterar sua árvore de trabalho."). As
predefinições são:

- revisar em relação a uma branch base (use `origin/develop`)
- revisar alterações não commitadas
- revisar um commit
- instruções de revisão personalizadas (cole o [prompt de revisão](../../../agentic/prompts/04-review.md))

Execute a revisão em uma sessão nova, como orienta
[a página de papéis dos agentes](../agents.md), para que o revisor não
compartilhe as suposições do autor. Leia também você mesmo o diff:

```sh
git diff origin/develop...
```

## Limites e custos
A OpenAI publica os planos e os limites em sua página de preços. Este guia não
informa números, porque eles mudam. A página nomeia estes tipos de limite:

- uma franquia de uso incluída por plano, compartilhada entre mensagens locais e
  tarefas na nuvem
- limites por janela de tempo que são reiniciados em um cronograma e limites
  semanais em alguns planos
- um consumo que depende do modelo, do tamanho da tarefa e das ferramentas
  usadas
- modos mais rápidos que consomem a franquia mais depressa
- créditos ou cobrança por uso para ir além dos limites incluídos
- cobrança separada para sessões que usam uma chave de API

Os planos que incluem o Codex são Free, Go, Plus, Pro, Business, educacionais e
corporativos, além de uma opção com chave de API. Consulte a
[página de preços](https://learn.chatgpt.com/docs/pricing) para ver os termos
atuais.

## Situação deste guia
Verificado em 2026-11-24 na máquina de desenvolvimento do repositório (macOS Intel).

| Etapa | Situação |
|---|---|
| Ler as páginas de instalação, login, `AGENTS.md`, `codex exec`, `/review` e limites | Concluída |
| Instalar o `codex` | Não testada: a ferramenta não está instalada nesta máquina |
| Fazer login | Não testada: exige uma conta da OpenAI (um plano do ChatGPT ou uma chave de API) |
| Executar os prompts de plano e de implementação, de forma interativa e com `codex exec` | Não testada: exige a ferramenta e uma conta |
| Executar `/review` | Não testada: exige a ferramenta e uma conta |
| `scripts/verify-all.sh python/cli` | Não testada com esta ferramenta. O script é o mesmo para todas as ferramentas. |

Um teste posterior com uma conta pode alterar esta tabela. Os comandos acima
vêm da documentação da OpenAI, não de uma execução.

## Fontes
Todas as páginas foram lidas em 2026-11-24.

| Afirmação | Fonte |
|---|---|
| Comandos de instalação, início do `codex`, login com o ChatGPT, opção de chave de API, licença Apache-2.0 | OpenAI, Codex repository: <https://github.com/openai/codex> |
| Primeira execução, login, `/init`, `/status`, `/permissions`, `/review`, link para `codex exec` | OpenAI, Codex CLI: <https://learn.chatgpt.com/docs/codex/cli> |
| Locais, ordem e combinação de `AGENTS.md` e `AGENTS.override.md`, limite de 32 KiB, comando para mostrar as instruções carregadas | OpenAI, AGENTS.md: <https://learn.chatgpt.com/docs/agent-configuration/agents-md> |
| `codex exec`: padrão somente leitura, `--sandbox workspace-write`, login salvo, `CODEX_API_KEY`, fluxos de saída | OpenAI, Non-interactive mode: <https://learn.chatgpt.com/docs/non-interactive-mode> |
| Modos de sandbox, políticas de aprovação, predefinição "Auto" em pastas Git, rede desativada por padrão | OpenAI, Agent approvals and security: <https://learn.chatgpt.com/docs/agent-approvals-security> |
| Predefinições do `/review` e o fato de que ele não altera a árvore de trabalho | OpenAI, Code review: <https://learn.chatgpt.com/docs/code-review?surface=cli> |
| Planos que incluem o Codex e os tipos de limite | OpenAI, Pricing: <https://learn.chatgpt.com/docs/pricing> |
