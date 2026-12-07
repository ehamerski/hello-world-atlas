---
source: docs/agentic/tools/gemini-cli.md
source_sha: 48ee9c58aebf3703d75a71ebee72dc39f5427c23
---
# Gemini CLI: construir uma implementação de Hello World

Este guia mostra como usar o Gemini CLI (o agente de linha de comando do
Google, `gemini`) para construir uma implementação de Hello World com o
[método agêntico](../method.md). O exemplo é `python/cli`. A especificação e
os quatro prompts vêm da pasta [`agentic/`](../../../agentic/README.md) e
funcionam sem alterações.

- [Instalar e fazer login](#instalar-e-fazer-login)
- [Onde fica o arquivo de instruções](#onde-fica-o-arquivo-de-instruções)
- [Executar a especificação do Hello World](#executar-a-especificação-do-hello-world)
- [Verificar](#verificar)
- [Revisar o diff](#revisar-o-diff)
- [Limites e custos](#limites-e-custos)
- [Status deste guia](#status-deste-guia)
- [Fontes](#fontes)

## Instalar e fazer login
O Google documenta estas formas de instalar a ferramenta:

```sh
# Run without installing (needs Node.js)
npx @google/gemini-cli

# Install with npm
npm install -g @google/gemini-cli

# Homebrew (macOS and Linux)
brew install gemini-cli

# MacPorts (macOS)
sudo port install gemini-cli
```

Inicie-a a partir de uma pasta de projeto:

```sh
gemini
```

O repositório é de código aberto, sob a Apache License 2.0.

**Confira primeiro as opções de login.** A situação do login mudou em 2026,
e as páginas que o Google publica não concordam em todos os detalhes:

- O README do repositório diz que o acesso individual gratuito e os planos
  Google AI Pro e Ultra passaram para outro produto, o Antigravity CLI, em 18
  de junho de 2026. Ele nomeia o público do Gemini CLI como as organizações
  com Gemini Code Assist Standard ou Enterprise, ou com Code Assist for GitHub
  no Google Cloud, além de chaves antigas pagas de API ou do Vertex AI.
- O site de documentação também diz que o Gemini CLI foi substituído pelo
  Antigravity CLI em 18 de junho de 2026 para usuários do nível gratuito e do
  Google One. A página de autenticação dele ainda lista uma conta pessoal do
  Google entre os métodos de login.

Os métodos de login documentados são:

| Método | Como |
|---|---|
| Sign in with Google | Escolha-o quando a ferramenta iniciar. Uma licença paga do Code Assist exige que `GOOGLE_CLOUD_PROJECT` seja definido antes |
| Chave de API do Gemini | Defina `GEMINI_API_KEY` no seu shell |
| Vertex AI | Três opções: Application Default Credentials, uma chave JSON de conta de serviço ou uma chave de API do Google Cloud em `GOOGLE_API_KEY`. Com qualquer uma delas, defina `GOOGLE_CLOUD_PROJECT` e `GOOGLE_CLOUD_LOCATION` |

Use `/auth` dentro de uma sessão para mudar o método. Trate uma chave de API
como um segredo: não a cole em um prompt nem a coloque em um arquivo do
repositório. Leia a [página de autenticação](https://www.geminicli.com/docs/get-started/authentication)
atual antes de planejar um teste.

## Onde fica o arquivo de instruções
O Gemini CLI lê `GEMINI.md`. Por padrão, ele carrega os arquivos nesta
ordem:

1. O arquivo global `~/.gemini/GEMINI.md`, para todos os projetos.
2. Os arquivos `GEMINI.md` da pasta atual até a raiz do projeto (a pasta que
   tem `.git`).
3. Os arquivos `GEMINI.md` em subpastas, exceto o que `.gitignore` ou
   `.geminiignore` ignoram.

O Gemini CLI une todos os arquivos que encontra. Uma configuração altera os
nomes dos arquivos. Para fazê-lo ler também `AGENTS.md`, coloque isto em
`.gemini/settings.json` ou `~/.gemini/settings.json`:

```json
{
  "context": {
    "fileName": ["AGENTS.md", "GEMINI.md"]
  }
}
```

Um `GEMINI.md` mínimo para este repositório:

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

Comandos úteis dentro de uma sessão: `/init` analisa a pasta e escreve um
`GEMINI.md` (leia-o antes de mantê-lo), `/memory show` imprime as
instruções combinadas que estão carregadas, e `/memory refresh` carrega os
arquivos novamente depois que você os edita.

## Executar a especificação do Hello World
Trabalhe em um worktree do Git separado, para que o agente não possa alterar
sua branch:

```sh
git worktree add ../hello-python-cli -b feat/python-cli-agent origin/develop
cd ../hello-python-cli
```

Um worktree novo não tem dependências instaladas. O agente executa a etapa
de instalação nele. Em seguida, copie o
[modelo de especificação](../../../agentic/spec-template.md) para um arquivo
fora do repositório, por exemplo `~/specs/python-cli.md`, e preencha a
linguagem (`python`), a categoria (`cli`) e os demais campos.

**Interativo.** Inicie `gemini` no worktree. Digite `/plan` para passar ao
modo Plan (Plan Mode), que é somente de leitura, e cole o primeiro prompt
([plano](../../../agentic/prompts/01-plan.md)) com os marcadores
substituídos. Leia o plano e aprove-o. Saia do modo Plan e cole o prompt de
[implementação](../../../agentic/prompts/02-implement.md) uma vez por
tarefa. No modo de aprovação padrão, a ferramenta pergunta antes de executar
uma ferramenta. No modo `auto_edit`, ela aprova sozinha as ferramentas de
edição.

**Não interativo.** A opção `-p` executa um prompt e termina:

```sh
gemini -p "$(cat ~/prompts/01-plan-python-cli.md)"
gemini -p "$(cat ~/prompts/02-implement-python-cli.md)" --approval-mode auto_edit
```

`--output-format json` retorna um único objeto JSON com a resposta e
estatísticas. `--output-format stream-json` retorna um evento JSON por
linha. O modo headless também é iniciado quando a ferramenta executa sem um
terminal, e pode receber um prompt por pipe: `echo "Explain this code" | gemini`.
As páginas lidas para este guia não dizem como o modo headless trata
uma chamada de ferramenta que exige aprovação e que o `auto_edit` não cobre,
como executar um script. Confira isso em um worktree descartável antes de
confiar nele. A opção `--yolo` aprova todas as ações. Use-a apenas em um
worktree que você possa apagar.

Os códigos de saída são 0 para sucesso, 1 para um erro geral ou de API, 42
para um erro de entrada e 53 quando o limite de turnos é excedido.

O ponto de aprovação (gate) continua com você. Leia cada resultado antes de
iniciar o prompt seguinte.

## Verificar
A verificação é `scripts/verify-all.sh python/cli`. Use o
[prompt de verificação](../../../agentic/prompts/03-verify.md): o agente
executa o script e mostra a saída completa. Leia você mesmo a saída bruta.
Não aceite um resumo.

Ou execute o script você mesmo no worktree:

```sh
scripts/verify-all.sh python/cli
```

## Revisar o diff
A documentação não lista nenhum comando de revisão embutido. O comando
`/setup-github` configura GitHub Actions que revisam pull requests com o
Gemini, o que é um trabalho diferente de revisar um diff local. Para revisar
localmente:

1. Abra uma sessão nova: `gemini` em um novo terminal. Não reutilize a
   sessão que escreveu o código.
2. Digite `/plan` para que o revisor comece em modo somente de leitura.
3. Cole o [prompt de revisão](../../../agentic/prompts/04-review.md) com o
   nome da branch e o caminho da especificação.

A sessão nova segue a [página de papéis de agentes](../agents.md): um
revisor que não escreveu o código não compartilha as suposições de quem o
escreveu. Leia também o diff você mesmo:

```sh
git diff origin/develop...
```

## Limites e custos
O Google publica os limites e a cobrança em uma única página,
[Gemini CLI: Quotas and pricing](https://www.geminicli.com/docs/resources/quota-and-pricing).
Este guia não traz números, porque eles mudam. A página nomeia estes tipos
de limite e de cobrança:

- tetos diários de requisições por usuário, que dependem do método de login
  e da assinatura
- limites de requisições por minuto, com uma disponibilidade que pode cair
  quando a demanda é alta
- restrições de modelos em alguns níveis, por exemplo uma chave de API
  gratuita
- assinaturas de preço fixo, para contas pessoais e para contas de
  organizações
- cobrança conforme o uso por meio do Vertex AI ou de uma chave de API paga,
  por modelo e uso de tokens

Em uma sessão, `/stats model` mostra o uso atual de tokens e os limites. Leia
o aviso sobre login acima antes de escolher um nível.

## Status deste guia
Verificado em 2026-11-24 na máquina de desenvolvimento do repositório (macOS
Intel).

| Etapa | Status |
|---|---|
| Ler as páginas de instalação, login, `GEMINI.md`, headless, comandos, configuração e cotas | Concluída |
| Instalar o `gemini` | Não testada: a ferramenta não está instalada nesta máquina |
| Fazer login | Não testada: exige uma conta Google com um plano compatível ou uma chave de API |
| Executar os prompts de plano e de implementação, interativamente e com `-p` | Não testada: exige a ferramenta e uma conta |
| Revisão em uma sessão nova | Não testada: exige a ferramenta e uma conta |
| `scripts/verify-all.sh python/cli` | Não testada com esta ferramenta. O script é o mesmo para todas as ferramentas. |

Um teste posterior com uma conta pode alterar esta tabela. Os comandos acima
vêm da documentação do Google, não de uma execução.

## Fontes
Todas as páginas foram lidas em 2026-11-24, exceto a página de autenticação, que foi lida de novo em 2026-12-07 para a linha do Vertex AI.

| Afirmação | Fonte |
|---|---|
| Comandos de instalação, início com `gemini`, três métodos de login, `-p`, Apache License 2.0, o aviso de 18 de junho de 2026 e o público | Google, Gemini CLI repository: <https://github.com/google-gemini/gemini-cli> |
| Métodos de login, autenticação headless, o aviso de substituição | Google, Gemini CLI authentication: <https://www.geminicli.com/docs/get-started/authentication> |
| Ordem de carregamento do `GEMINI.md`, comandos `/memory`, `context.fileName` | Google, GEMINI.md files: <https://google-gemini.github.io/gemini-cli/docs/cli/gemini-md.html> |
| `-p`, `--prompt`, entrada padrão, `--yolo`, `--approval-mode auto_edit` | Google, Headless mode: <https://google-gemini.github.io/gemini-cli/docs/cli/headless.html> |
| Gatilho do modo headless sem terminal, formatos de saída, códigos de saída | Google, Headless mode: <https://www.geminicli.com/docs/cli/headless> |
| Comandos de barra (`/init`, `/plan`, `/memory`, `/auth`, `/stats`, `/setup-github`) e o fato de nenhum comando de revisão constar da lista | Google, Commands: <https://www.geminicli.com/docs/reference/commands> |
| Modos de aprovação `default`, `auto_edit`, `plan`, `yolo` | Google, Configuration: <https://www.geminicli.com/docs/reference/configuration> |
| Tipos de limite e de cobrança | Google, Quotas and pricing: <https://www.geminicli.com/docs/resources/quota-and-pricing> |
