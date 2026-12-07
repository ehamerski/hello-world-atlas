---
source: docs/agentic/tools/claude-code.md
source_sha: d70745d4c3ad2dde59222742a058cd026115f99c
---
# Claude Code: construir uma implementação de Hello World

Este guia mostra como usar o Claude Code (o agente de programação da
Anthropic, iniciado com `claude`) para construir uma implementação de Hello
World com o [método agêntico](../method.md). O exemplo é `python/cli`. A
especificação e os quatro prompts vêm da pasta
[`agentic/`](../../../agentic/README.md) e funcionam sem alterações.

- [Instalar e fazer login](#instalar-e-fazer-login)
- [Onde fica o arquivo de instruções](#onde-fica-o-arquivo-de-instruções)
- [Executar a especificação do Hello World](#executar-a-especificação-do-hello-world)
- [Verificar](#verificar)
- [Revisar o diff](#revisar-o-diff)
- [Limites e custos](#limites-e-custos)
- [Status deste guia](#status-deste-guia)
- [Fontes](#fontes)

## Instalar e fazer login
A Anthropic recomenda o instalador nativo. No macOS, no Linux e no WSL:

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

O Homebrew também funciona no macOS, e existem instaladores para PowerShell
e winget no Windows. Consulte a
[página de configuração](https://code.claude.com/docs/en/setup) para cada
um.

```sh
brew install --cask claude-code
```

Abra um novo terminal e confira a instalação:

```sh
claude --version
claude doctor
```

`claude doctor` imprime diagnósticos somente de leitura da instalação e das
configurações.

Para fazer login, execute `claude` em uma pasta de projeto e siga as
instruções do navegador. O Claude Code exige uma conta Pro, Max, Ultra, Team,
Enterprise ou Console. O plano gratuito do claude.ai não o inclui. A
Anthropic também documenta o uso por meio do Amazon Bedrock, do Agent
Platform do Google Cloud e do Microsoft Foundry. Não cole uma chave nem um
token em um prompt ou em um arquivo do repositório.

## Onde fica o arquivo de instruções
O Claude Code lê `CLAUDE.md`. Em um projeto, coloque-o em `./CLAUDE.md` ou em
`./.claude/CLAUDE.md`. Existem outros locais:

| Onde | Arquivo | Uso |
|---|---|---|
| Projeto | `./CLAUDE.md` ou `./.claude/CLAUDE.md` | Regras compartilhadas com a equipe por meio do Git |
| Local | `./CLAUDE.local.md` | Anotações próprias para o projeto; adicione-o ao `.gitignore` |
| Usuário | `~/.claude/CLAUDE.md` | Suas preferências para todos os projetos |
| Regras com escopo | `.claude/rules/` | Regras para parte do código |

O Claude Code carrega os arquivos da pasta de trabalho e das pastas acima
dela no início de uma sessão. Os arquivos em subpastas são carregados quando
o Claude trabalha ali. A Anthropic afirma que o Claude trata o `CLAUDE.md`
como contexto e não como configuração imposta. Uma regra que deve valer
sempre pertence a uma regra de permissão ou a um hook. A Anthropic sugere
manter cada arquivo com menos de 200 linhas.

O Claude Code também pode ler `AGENTS.md`, mas, por padrão, somente quando
não existe `CLAUDE.md` na pasta de trabalho nem acima dela. Se um projeto
tem os dois, coloque `@AGENTS.md` no início do `CLAUDE.md` para importá-lo.
Este repositório tem o próprio `CLAUDE.md`; por isso, ele é lido primeiro.

Um `CLAUDE.md` mínimo para este repositório:

```markdown
# Instructions for Claude Code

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

Dentro de uma sessão, `/init` pede ao Claude que escreva um `CLAUDE.md`
inicial. Se já existir um, ele sugere alterações e não o sobrescreve. Leia o
que ele escreve antes de mantê-lo.

## Executar a especificação do Hello World
Trabalhe em um worktree do Git separado, para que o agente não possa alterar
sua branch:

```sh
git worktree add ../hello-python-cli -b feat/python-cli-agent origin/develop
cd ../hello-python-cli
```

O Claude Code também pode criar um worktree por conta própria
(`claude --worktree <name>`). Essa forma cria a branch `worktree-<name>` em
`.claude/worktrees/`. Este guia usa o comando simples do Git; assim, o nome
da branch é escolhido por você. Um worktree novo não tem dependências
instaladas. O agente executa a etapa de instalação nele.

Copie o [modelo de especificação](../../../agentic/spec-template.md) para um
arquivo fora do repositório, por exemplo `~/specs/python-cli.md`, e preencha
a linguagem (`python`), a categoria (`cli`) e os demais campos.

**Interativo.** Inicie `claude` no worktree. Para planejar sem nenhuma
edição, inicie no modo de planejamento ou pressione `Shift+Tab` em uma sessão
até que a barra de status mostre o modo de planejamento:

```sh
claude --permission-mode plan
```

Cole o primeiro prompt ([plano](../../../agentic/prompts/01-plan.md)) com os
marcadores substituídos. No modo de planejamento, o Claude pode ler arquivos
e executar comandos para explorar, depois escreve um plano, e as edições
permanecem bloqueadas até que você aprove. Leia o plano antes de aprová-lo.
Depois, saia do modo de planejamento e cole o prompt de
[implementação](../../../agentic/prompts/02-implement.md) uma vez por
tarefa.

**Não interativo.** `claude -p` executa um prompt e termina. Ele termina com
o código 0 em caso de sucesso. `--allowedTools` lista as ferramentas que
executam sem pedir confirmação, e `--permission-mode dontAsk` nega toda
chamada que não seja permitida. O prompt de plano precisa apenas de
ferramentas de leitura:

```sh
claude -p "$(cat ~/prompts/01-plan-python-cli.md)" \
  --permission-mode dontAsk \
  --allowedTools "Read" "Glob" "Grep"
```

O prompt de implementação precisa gravar arquivos e executar os scripts da
nova pasta. Esta lista é a usada no teste descrito em
[Status deste guia](#status-deste-guia):

```sh
claude -p "$(cat ~/prompts/02-implement-python-cli.md)" \
  --add-dir ~/specs \
  --permission-mode dontAsk \
  --max-budget-usd 3 \
  --allowedTools "Read" "Write" "Edit" "Glob" "Grep" \
    "Bash(ls *)" "Bash(cat *)" "Bash(cp *)" "Bash(mkdir *)" "Bash(chmod *)" \
    "Bash(grep *)" "Bash(sh -n *)" "Bash(./install.sh*)" "Bash(./run.sh*)" \
    "Bash(git add *)" "Bash(git commit *)" "Bash(git status*)" \
    "Bash(git diff*)" "Bash(git log*)"
```

`--add-dir` permite que o Claude leia a pasta de especificações fora do
repositório. As entradas `Bash(...)` usam a sintaxe de regras de permissão da
Anthropic: o espaço antes de `*` é relevante. A lista não inclui `git push`;
assim, o agente não pode fazer push. Tudo o que não está na lista é negado e
aparece no campo `permission_denials` de `--output-format json`. Se o agente
precisar de algo mais, leia a negação e decida por conta própria.

Uma execução que não pode fazer perguntas pode parar antes do fim em uma
etapa negada. Adicione a ferramenta à lista somente depois de ler por que ela
é necessária.

O ponto de aprovação (gate) continua com você. Leia cada resultado antes de
iniciar o prompt seguinte.

## Verificar
A verificação é `scripts/verify-all.sh python/cli`. Use o
[prompt de verificação](../../../agentic/prompts/03-verify.md): o agente
executa o script e mostra a saída completa. Leia você mesmo a saída bruta.
Não aceite um resumo.

O script inicia o programa; por isso, execute-o você mesmo no worktree ou
adicione `Bash(scripts/verify-all.sh *)` às ferramentas permitidas para o
prompt de verificação:

```sh
scripts/verify-all.sh python/cli
```

Execute uma verificação por vez. Uma execução bem-sucedida termina com uma
linha como `1 passed, 0 failed`.

## Revisar o diff
O Claude Code tem um comando de revisão. Em uma sessão, digite
`/code-review` (`/review` é um alias). A Anthropic afirma que ele revisa as
alterações da sua branch em um subagente novo, com contexto próprio, e que
relata os achados e não edita arquivos, a menos que você acrescente `--fix`.
O alvo pode ser um intervalo de branches:

```text
/code-review origin/develop...feat/python-cli-agent
```

A revisão segue o seu `CLAUDE.md`. Em uma execução com `-p`, ele espera a
revisão e imprime os achados na resposta.

A Anthropic também descreve uma revisão em relação a um arquivo de
especificação, que combina com este método. Peça-a em uma sessão nova e
nomeie a especificação:

```text
Use a subagent to review the diff of the branch against ~/specs/python-cli.md.
Check that every requirement is met. Report gaps that affect correctness and
skip style.
```

Ou cole o [prompt de revisão](../../../agentic/prompts/04-review.md) em uma
sessão nova, para que o revisor não compartilhe as suposições do autor,
como aconselha a [página de papéis de agentes](../agents.md). Um papel de
revisor pode ser um arquivo em `.claude/agents/` com ferramentas somente de
leitura; a página de papéis mostra um. Leia também o diff você mesmo:

```sh
git diff origin/develop...
```

## Limites e custos
A Anthropic publica os planos em sua [página de preços](https://claude.com/pricing)
e descreve o acompanhamento de custos em sua [página de custos](https://code.claude.com/docs/en/costs.md).
Este guia não traz números, porque eles mudam. As páginas nomeiam estes
tipos de limite e de custo:

- uma franquia por usuário nos planos de assinatura, com uma janela de sessão
  que é reiniciada em um horário programado e uma janela semanal
- créditos de uso, para ultrapassar a franquia do plano, com limites de gasto
- cobrança por token para contas do Console e de provedores de nuvem
- consumo que cresce com o tamanho do contexto, o modelo e o nível de
  esforço, e com os subagentes, que enviam as próprias requisições
- limites de taxa por organização para o uso da API

Para ver o uso, execute `/usage` em uma sessão. Com `--output-format json`,
uma execução de `claude -p` também informa o custo estimado.
`--max-budget-usd` limita o gasto de uma execução. A Anthropic chama esses
valores de estimativas que podem diferir da fatura.

## Status deste guia
Verificado em 2026-11-24 na máquina de desenvolvimento do repositório (macOS
Intel), com o Claude Code 2.1.314. A máquina já tinha o Claude Code instalado
e com login feito; por isso, as etapas de instalação e de login não foram
repetidas.

| Etapa | Status |
|---|---|
| Ler as páginas de configuração, memória, headless, boas práticas, worktrees, `/code-review`, modos de permissão e custos | Concluída |
| `claude --version` | Testada: imprimiu `2.1.314 (Claude Code)` |
| Instalar com o instalador nativo ou o Homebrew | Não testada: o Claude Code já estava instalado |
| Fazer login | Não testada: a máquina já tinha login feito. Este guia não fez login |
| Prompt de implementação com `claude -p`, usando a lista de ferramentas permitidas acima | Testada, passou (veja abaixo) |
| `scripts/verify-all.sh python/cli` sobre o resultado | Testada, passou (veja abaixo) |
| Prompt de plano no modo de planejamento ou com `claude -p` | Não testada |
| Prompt de verificação por meio do agente | Não testada. O script foi executado manualmente |
| `/code-review` | Não testada: usaria a franquia da conta para uma revisão de que o teste não precisava |
| `claude --permission-mode plan`, `/init`, `claude --worktree` | Não testadas; os comandos vêm da documentação |

**O teste.** Um worktree Git temporário fora do repositório foi criado a
partir de `origin/develop` com `git worktree add --detach`. A pasta
`languages/python/cli` foi removida ali, e a remoção sofreu commit. O prompt
de implementação foi então executado uma vez por `claude -p` com as opções
mostradas acima, uma especificação preenchida e um plano de uma única tarefa.
A execução terminou com código de saída 0 após 36 turnos e cerca de 2
minutos e 40 segundos, dentro do limite de orçamento. O Claude Code fez um
commit que adicionou `hello.py`, `install.sh`, `run.sh` e `README.md`.
Nenhum marcador de modelo foi deixado. Em seguida, `scripts/verify-all.sh python/cli` foi executado uma vez nesse
worktree. Ele terminou com status 0 e imprimiu `1 passed, 0 failed,
0 skipped on macos-intel`. O worktree temporário foi removido depois.

Três achados do teste:

- `--permission-mode dontAsk` negou nove chamadas, entre elas a tentativa do
  próprio agente de executar `scripts/verify-all.sh`, três consultas web às
  páginas do Homebrew e do Debian e algumas cadeias de comandos com `cd` e
  `;`. O agente contornou as negações. Ele deixou de fora os fatos que não
  conseguiu ler e informou isso, que é o que o prompt de implementação pede.
  Confira a saída em busca dessas omissões.
- A verificação do próprio agente executou `run.sh --verify` na nova pasta,
  o que a lista de permitidos cobre. Isso não equivale a
  `scripts/verify-all.sh`; portanto, a etapa de verificação continua sendo
  sua.
- Sem entrada padrão conectada, `claude -p` imprimiu um aviso de que não
  recebeu dados em stdin após 3 segundos e prosseguiu. Redirecione com
  `< /dev/null` para evitar a espera.

Um teste mostra que o fluxo pode funcionar. Ele não mostra que sempre
funciona. Outra execução pode diferir; por isso, leia o diff a cada vez. O
conteúdo do README gerado não foi revisado para este guia.

## Fontes
Todas as páginas foram lidas em 2026-11-24.

| Afirmação | Fonte |
|---|---|
| Comandos de instalação, `claude --version`, `claude doctor`, login por meio de `claude`, tipos de conta aceitos | Anthropic, Advanced setup: <https://code.claude.com/docs/en/setup> |
| Locais, escopos e carregamento do `CLAUDE.md`, "context, not enforced configuration" (tradução livre: "contexto, não configuração imposta"), recomendação de 200 linhas, `/init`, leitura de `AGENTS.md` e importação com `@AGENTS.md` | Anthropic, How Claude remembers your project: <https://code.claude.com/docs/en/memory> |
| `claude -p`, código de saída, `--allowedTools` e sintaxe de regras, `--permission-mode`, `--output-format json` com custo, `--add-dir` | Anthropic, Run Claude Code programmatically: <https://code.claude.com/docs/en/headless.md> |
| `--max-budget-usd` como limite de uma execução | A mesma página, seção "Background tasks at exit", que nomeia a opção e diz que uma execução para no seu limite. A lista de opções em si não foi lida |
| Modo de planejamento, `--permission-mode plan`, `Shift+Tab`, `dontAsk` | Anthropic, Permission modes: <https://code.claude.com/docs/en/permission-modes.md> |
| `claude --worktree`, branch `worktree-<name>`, `git worktree add` para worktrees manuais, um worktree novo não tem dependências instaladas | Anthropic, Run parallel sessions with worktrees: <https://code.claude.com/docs/en/worktrees> e as boas práticas abaixo |
| `/code-review`, alias `/review`, alvo de intervalo de branches, subagente novo, `--fix`, segue o `CLAUDE.md`, execução em primeiro plano com `-p` | Anthropic, Review locally with /code-review: <https://code.claude.com/docs/en/code-review-local> |
| Revisão em relação a um arquivo de especificação com um subagente, uma segunda sessão como revisora, subagente revisor somente de leitura | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |
| Tipos de limite e de custo, `/usage`, créditos de uso, estimativas | Anthropic, Manage costs effectively: <https://code.claude.com/docs/en/costs.md> |
| Preços dos planos | Anthropic, Pricing (com link, sem citação): <https://claude.com/pricing> |

O teste em "Status deste guia" é a experiência deste projeto e não tem fonte
externa.
