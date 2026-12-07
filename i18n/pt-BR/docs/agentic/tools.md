---
source: docs/agentic/tools.md
source_sha: d6a105b6c5f67d2ff01ffa9d0cac115703196d0d
---
# Ferramentas de programação: um guia para cada uma

O [método agêntico](method.md) funciona com qualquer ferramenta de
programação com IA. Esta página lista as ferramentas que têm um guia aqui,
diz como os guias são construídos e nomeia mais uma ferramenta, com uma seção
curta. Ela também diz por que o Cursor não tem guia. Cada guia usa a mesma especificação e os mesmos quatro prompts da pasta
[`agentic/`](../../agentic/README.md) e mostra como executá-los com a
ferramenta em questão.

- [Os guias](#os-guias)
- [O que todo guia contém](#o-que-todo-guia-contém)
- [Como uma ferramenta foi escolhida](#como-uma-ferramenta-foi-escolhida)
- [Cline: uma seção curta](#cline-uma-seção-curta)
- [Ferramentas sem guia](#ferramentas-sem-guia)
- [Fontes](#fontes)

## Os guias
| Ferramenta | Fornecedor | Onde executa | Arquivo de instruções | Guia |
|---|---|---|---|---|
| Claude Code | Anthropic | Terminal, VS Code e JetBrains, aplicativo desktop, web | `CLAUDE.md` | [Claude Code](tools/claude-code.md) |
| GitHub Copilot | GitHub | VS Code, GitHub.com (agente na nuvem), Copilot CLI | `.github/copilot-instructions.md`, `AGENTS.md` | [GitHub Copilot](tools/github-copilot.md) |
| OpenAI Codex | OpenAI | Terminal, extensão de IDE, nuvem | `AGENTS.md` | [OpenAI Codex](tools/openai-codex.md) |
| Gemini CLI | Google | Terminal | `GEMINI.md` | [Gemini CLI](tools/gemini-cli.md) (leia antes o aviso sobre o login) |

As colunas "Onde executa" e "Arquivo de instruções" repetem o que a
documentação dos fornecedores afirma. A tabela de
[arquivos de instruções lado a lado](agents.md#instruction-files-side-by-side)
diz como cada ferramenta combina vários arquivos.

## O que todo guia contém
Todo guia tem as mesmas seis seções, na mesma ordem, para que as ferramentas
possam ser comparadas:

1. **Instalar e fazer login.** O que instalar, a partir da página do próprio
   fornecedor, e de que conta a ferramenta precisa.
2. **Onde fica o arquivo de instruções.** O nome e o local do arquivo que a
   ferramenta lê, com um exemplo curto para este repositório.
3. **Executar a especificação do Hello World.** A especificação e os prompts
   de `agentic/`, com os comandos da própria ferramenta, para o exemplo
   `python/cli`.
4. **Verificar.** A verificação é `scripts/verify-all.sh`, a mesma para todas
   as ferramentas.
5. **Revisar o diff.** O recurso de revisão da ferramenta, se a documentação
   dela citar um, e uma revisão em uma sessão nova.
6. **Limites e custos.** Links para as páginas do fornecedor, não números.
   Planos e preços mudam; por isso, a página que os mantém é o lugar certo
   para consultá-los.

Uma última seção, "Status deste guia", diz quais etapas foram executadas na
máquina dos mantenedores e quais não foram, e por quê. Uma etapa que não foi
executada é registrada como não testada.

## Como uma ferramenta foi escolhida
Uma ferramenta tem um guia quando sua documentação está atualizada, quando
teve uma versão publicada nos últimos seis meses e quando suas próprias
páginas trazem um número de uso datado. Três das quatro ferramentas atendem
aos três critérios.

- **GitHub Copilot** não tem uma versão publicada do produto como um todo, e
  o número de uso que o GitHub mostra refere-se apenas ao repositório do
  Copilot CLI.

## Cline: uma seção curta
Cline é um agente de programação de código aberto. O GitHub o descreve como
um "autonomous coding agent as an SDK, IDE extension, or CLI assistant"
(tradução livre: "agente de programação autônomo como SDK, extensão de IDE ou
assistente de CLI"). Ele não tem um guia completo, mas o método funciona com
ele:

- **Arquivo de instruções.** O Cline lê regras de uma pasta `.clinerules/` ou
  `.cline/rules/` na raiz do projeto. Ele também detecta `.cursorrules`,
  `.windsurfrules` e `AGENTS.md`. A documentação do Cline diz que as pastas de
  regras funcionam no VS Code, no aplicativo desktop e na CLI; portanto, o
  `AGENTS.md` da
  [estrutura recomendada](agents.md#a-layout-that-works-with-every-tool)
  funciona.
- **Versão.** A versão mais recente lida em 2026-11-24 era a v4.1.27,
  publicada em 2026-11-21 (API do GitHub).
- **Licença.** Apache-2.0, como o GitHub mostra para o repositório.
- **Não testado.** Nenhuma etapa do Cline foi executada para este
  repositório.

## Ferramentas sem guia
Existem outros agentes de programação. Eles não têm guia porque a regra de
guia acima não é atendida por eles ou porque nenhuma página oficial confirma
o que um guia exigiria. O método e os prompts não dependem de uma ferramenta;
portanto, as etapas dos outros guias se aplicam: coloque as regras no arquivo
de instruções da ferramenta, execute os quatro prompts e deixe que
`scripts/verify-all.sh` decida.

- **Cursor.** As próprias páginas do Cursor diziam em 2026-12-07 que "Cursor is
  now Grok Build" (tradução livre: "O Cursor agora é o Grok Build"), e sua
  documentação redireciona para a documentação do Grok Build em
  <https://docs.grok.com/build>. Este repositório não tem guia para o Cursor
  nem para o Grok Build. Nenhum dos dois foi testado, e o leitor deve começar
  pela documentação atual do fornecedor.

## Fontes
Todas as páginas foram lidas em 2026-11-24, exceto onde uma linha indica
outra data.

| Afirmação | Fonte |
|---|---|
| Pastas de regras do Cline e os demais arquivos de regras que ele detecta | Cline, Cline Rules: <https://docs.cline.bot/customization/cline-rules> |
| Versão v4.1.27 do Cline e sua data, licença Apache-2.0, descrição | API do GitHub para o repositório: <https://api.github.com/repos/cline/cline/releases/latest> e <https://api.github.com/repos/cline/cline> |
| Cursor agora é o Grok Build; sua documentação redireciona | Cursor, Cursor is now a part of SpaceX (a página mostra o banner "Cursor is now Grok Build"), lida em 2026-12-07: <https://cursor.com/blog/joining-spacex>; documentação do Grok Build: <https://docs.grok.com/build> |
| Onde cada ferramenta executa e qual arquivo de instruções ela lê | As fontes de cada guia, com link na tabela de [Os guias](#os-guias) |
