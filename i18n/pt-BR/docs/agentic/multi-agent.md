---
source: docs/agentic/multi-agent.md
source_sha: ccaa0c6adb80c8c6981b551fb5a10820bbbef7fc
---
# Configurações multiagente

O [método agêntico](method.md) pode ser executado com um agente ou com vários.
Esta página mostra quatro formas de dividir o trabalho entre agentes, como os
agentes passam o trabalho uns aos outros, como executar implementadores em
paralelo sem que sobrescrevam o trabalho uns dos outros, onde uma pessoa aprova
e um exemplo prático com subagentes do Claude Code. Os papéis são os da
[página de papéis dos agentes](agents.md).

- [Comece com um agente](#comece-com-um-agente)
- [Quatro formas de dividir o trabalho](#quatro-formas-de-dividir-o-trabalho)
- [Um orquestrador com subagentes](#um-orquestrador-com-subagentes)
- [Como os agentes passam o trabalho uns aos outros](#como-os-agentes-passam-o-trabalho-uns-aos-outros)
- [Implementadores em paralelo em worktrees](#implementadores-em-paralelo-em-worktrees)
- [Pontos de aprovação humanos](#pontos-de-aprovação-humanos)
- [Exemplo prático: subagentes do Claude Code](#exemplo-prático-subagentes-do-claude-code)
- [O que evitar](#o-que-evitar)
- [Situação desta página](#situação-desta-página)
- [Fontes](#fontes)

## Comece com um agente
Uma implementação Hello World é uma tarefa pequena. Um único agente que
desempenha os quatro papéis, um após o outro, com uma pessoa como ponto de
aprovação (gate) após cada etapa, basta para ela. A orientação de design da
Anthropic recomenda "finding the simplest solution possible, and only
increasing complexity when needed" (tradução livre: "encontrar a solução mais
simples possível e aumentar a complexidade apenas quando necessário"). A
documentação do Claude Code acrescenta que as equipes de agentes "add
coordination overhead and use significantly more tokens than a single session"
(tradução livre: "acrescentam sobrecarga de coordenação e usam bem mais tokens
do que uma única sessão") e que, para tarefas sequenciais, edições no mesmo
arquivo ou trabalho com muitas dependências, uma sessão ou subagentes
funcionam melhor.

Use mais de um agente quando uma destas condições for verdadeira:

- **Contexto.** Uma tarefa lateral, como executar uma suíte de testes ou ler
  muitos arquivos, encheria a conversa principal com uma saída de que você não
  precisa de novo. Um subagente faz o trabalho em seu próprio contexto e devolve
  um resumo.
- **Independência.** O trabalho se divide em partes que tocam arquivos
  diferentes, por exemplo duas implementações em duas pastas.
- **Um olhar novo.** Um revisor que não escreveu o código começa sem a conversa
  do autor (consulte [Why separate roles](agents.md#why-separate-roles)).

## Quatro formas de dividir o trabalho
O Claude Code tem quatro formas documentadas de executar mais de um agente. A
tabela as descreve como a Anthropic o faz; outras ferramentas têm seus próprios
nomes para ideias semelhantes (consulte os [guias das ferramentas](tools.md)).

| Forma | O que é | Os agentes conversam entre si? | Use para |
|---|---|---|---|
| **Subagentes** | Auxiliares que uma sessão inicia. Cada um tem sua própria janela de contexto, seu prompt de sistema e sua lista de ferramentas, e devolve um resultado à sessão que o iniciou | Por padrão, devolvem o resultado ao chamador. Um subagente que o Claude nomeou ao iniciá-lo também pode enviar mensagens a outros agentes nomeados | Um papel com uma tarefa restrita: revisar, verificar, pesquisar |
| **Sessões paralelas em worktrees** | Sessões separadas que você mesmo inicia, cada uma em seu próprio worktree Git, em sua própria branch | Somente se você permitir que o Claude passe mensagens entre elas (veja abaixo) | Implementadores em paralelo que editam pastas diferentes |
| **Mensagens entre sessões** | O Claude lista suas outras sessões e envia uma mensagem de texto a uma delas | Sim. Uma mensagem é texto; nunca é a conversa nem os arquivos do remetente | Informar a uma sessão o que foi integrado ou o que a bloqueia |
| **Equipes de agentes** (experimental, desativado por padrão) | Uma sessão líder inicia colegas de equipe, que compartilham uma lista de tarefas e trocam mensagens diretamente | Sim, diretamente | Pesquisa, revisão e trabalho que se divide em módulos |

Para a tarefa do Hello World, as duas primeiras bastam. Esta página usa
subagentes para os papéis e worktrees para os implementadores em paralelo. As
equipes de agentes estão documentadas como experimentais, com limites para
retomar uma sessão e para o encerramento, e `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`
as ativa. Esta página não as usa.

## Um orquestrador com subagentes
Um agente, o **orquestrador**, é dono do plano. Ele não faz o trabalho por conta
própria. Entrega cada tarefa a um subagente que desempenha um papel, lê o que
volta e decide a próxima etapa. A Anthropic descreve o padrão como "a central
LLM dynamically breaks down tasks, delegates them to worker LLMs, and
synthesizes their results" (tradução livre: "um LLM central divide tarefas
dinamicamente, as delega a LLMs trabalhadores e sintetiza seus resultados") e o
recomenda para tarefas de programação em que o número de alterações não pode ser
previsto com antecedência.

No Claude Code, o orquestrador é a sessão principal. Ocorrem três formatos na
prática, e a documentação nomeia os dois últimos:

- **Cadeia.** Cada subagente termina e devolve um resultado, e a sessão
  principal repassa o que o seguinte precisa: implementador, depois verificador,
  depois revisor.
- **Paralelo.** Subagentes independentes são executados ao mesmo tempo e a
  sessão principal combina os resultados: dois implementadores, um por pasta.
- **Aninhado.** Um subagente pode iniciar subagentes próprios, até três camadas
  abaixo da sessão principal por padrão. Esta página não precisa disso.
  Definir `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` como `1` desativa o
  aninhamento, e deixar `Agent` fora da lista `tools` de um subagente impede que
  ele inicie outros.

Quatro fatos sobre subagentes moldam o design:

1. **Um subagente começa do zero.** Ele não vê a conversa, os arquivos que a
   sessão principal leu nem as skills que ela usou. Sua entrada é a mensagem de
   delegação que a sessão principal escreve, mais seu próprio prompt de
   sistema. Uma regra que o subagente deve seguir e que não está no arquivo de
   instruções vai nessa mensagem.
2. **Um subagente lê os arquivos de instruções.** Ele carrega os arquivos
   `CLAUDE.md` e os arquivos `AGENTS.md` que a sessão carrega, e recebe um
   instantâneo do status do git. Os subagentes internos Explore e Plan os
   ignoram.
3. **A lista de ferramentas é a permissão.** Um subagente sem `Write` e `Edit`
   em sua lista `tools` não pode editar arquivos. `tools` é uma lista de
   permissão; se for omitida, o subagente herda todas as ferramentas.
4. **Os resultados voltam ao contexto principal.** Muitos subagentes que
   devolvem, cada um, um relatório longo podem encher a conversa principal, e
   cada subagente consome tokens próprios. Peça um relatório curto e de formato
   fixo.

Por padrão, uma sessão pode executar 20 subagentes ao mesmo tempo; o limite é
uma configuração (`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`). Um limite tão alto
nada diz sobre o que o limite de taxa de um provedor ou seu orçamento permitem;
consulte [O que evitar](#o-que-evitar).

## Como os agentes passam o trabalho uns aos outros
Os agentes não compartilham memória. Cada um vê apenas o que lê ou o que lhe é
enviado; por isso, a passagem de trabalho precisa ser registrada por escrito.
Existem três canais, do mais ao menos confiável:

| Canal | O que passa | Observações |
|---|---|---|
| **Arquivos no repositório** | A especificação, o plano, a lista de tarefas, um relatório | Qualquer agente em qualquer ferramenta pode lê-los, e uma sessão nova pode continuar a partir deles. Esse é o contrato deste repositório: a [especificação](../../agentic/spec-template.md) é a entrada e os [prompts](../../agentic/prompts/) apontam para ela |
| **A mensagem de delegação e o resultado** | Um texto de tarefa para baixo, um resumo para cima | O que um subagente recebe e devolve. Mantenha os dois curtos e de forma fixa: para o implementador, branch, commit e a saída da verificação |
| **Mensagens entre sessões ou colegas de equipe** | Um texto curto | As mensagens entre sessões do Claude chegam como texto simples; uma menção `@` a um arquivo em uma mensagem não é anexada. As mensagens contam como uso, como um prompt que você digita |

Regras que decorrem disso:

- **Coloque em um arquivo o que precisa sobreviver.** Uma mensagem é um texto
  enviado a uma sessão; um arquivo de plano permanece no repositório para todas
  as sessões seguintes.
- **Passe referências, não cópias.** Envie o caminho da especificação e o nome da
  branch, não o texto da especificação.
- **Peça evidências no relatório.** O implementador devolve o comando que
  executou e a saída exata, para que o orquestrador não precise acreditar em uma
  descrição (consulte [as lições do método](method.md#lessons-learned)).
- **Uma mensagem não é uma instrução sua.** O Claude é instruído a nunca pedir a
  outra sessão uma ação que sua própria sessão negou, e a sessão que recebe a
  mensagem aplica suas próprias regras de permissão a tudo o que uma mensagem
  pede.

## Implementadores em paralelo em worktrees
Um worktree Git é uma segunda pasta de trabalho com sua própria branch e o mesmo
histórico. Dois implementadores em dois worktrees não conseguem sobrescrever os
arquivos um do outro. O Claude Code oferece duas formas de obter um:

- **Para uma sessão:** `claude --worktree <name>` (ou `-w`) inicia uma sessão em
  um novo worktree em `.claude/worktrees/<name>/`, em uma branch chamada
  `worktree-<name>`.
- **Para um subagente:** a linha de frontmatter `isolation: worktree` dá a cada
  execução desse subagente um worktree temporário. O Claude Code o remove quando
  o subagente termina sem alterações. Um worktree com alterações permanece até
  que uma varredura periódica possa removê-lo sem perder trabalho.

Pontos a considerar no design:

- **O ponto de partida.** Um novo worktree parte da branch padrão do repositório
  no remoto, a menos que a configuração `worktree.baseRef` diga `"head"`. Um
  implementador que precisa construir sobre trabalho ainda não integrado precisa
  de `"head"`.
- **Sem dependências.** Um worktree é um checkout novo, sem pacotes instalados e
  sem nenhum dos arquivos ignorados. O implementador executa `install.sh` nele, e
  um arquivo `.worktreeinclude` pode copiar arquivos ignorados escolhidos para os
  novos worktrees.
- **Os arquivos de instruções vêm da sessão principal.** Um subagente em seu
  próprio worktree obtém os arquivos de instruções da conversa principal, e não
  de seu worktree; assim, um `CLAUDE.md` diferente na branch do worktree não se
  aplica.
- **A integração é uma etapa separada.** Cada implementador termina com um
  commit em sua própria branch. Integrar as branches é tarefa do orquestrador,
  depois que a pessoa concorda. O papel de implementador não pode fazer merge
  nem push (consulte a [tabela de papéis](agents.md#the-four-roles)).
- **Cada um é dono de arquivos diferentes.** Os worktrees impedem que dois
  agentes sobrescrevam um ao outro na pasta de trabalho, mas duas branches que
  editam o mesmo arquivo ainda entram em conflito ao serem integradas. Neste
  repositório, uma implementação é uma pasta; portanto, as tarefas não se
  sobrepõem. A orientação da Anthropic para equipes diz o mesmo: divida o
  trabalho para que cada agente seja dono de um conjunto diferente de arquivos.
- **A verificação não é paralela.** Uma implementação web ocupa uma porta, e uma
  desktop precisa da tela. Execute o verificador de uma implementação por vez.

## Pontos de aprovação humanos
Toda etapa do [método](method.md) termina com uma pessoa. Com vários agentes, o
ponto de aprovação (gate) passa para os lugares em que o trabalho se junta:

| Ponto de aprovação | Antes de | O que a pessoa confere |
|---|---|---|
| 1. O plano | Qualquer implementador começar | A lista de tarefas e se as tarefas tocam pastas diferentes |
| 2. A integração | O orquestrador juntar as branches | Cada diff permanece dentro de sua tarefa, e a saída do verificador está anexada |
| 3. A revisão | O trabalho ser aceito | A lista de lacunas do revisor e a saída do verificador desta sessão |

O Claude Code tem recursos para os pontos de aprovação:

- O **modo de plano** (`claude --permission-mode plan`) mantém uma sessão somente
  leitura até que você aprove o plano dela.
- Os **modos e as regras de permissão** decidem o que é executado sem perguntar.
  Em `claude -p`, `--permission-mode dontAsk` nega tudo o que não estiver na
  lista `--allowedTools`; assim, uma execução não consegue fazer push nem merge
  a menos que você permita.
- Os **hooks** aplicam uma regra todas as vezes. Os eventos documentados incluem
  `SubagentStart` e `SubagentStop` e, para equipes de agentes, `TaskCreated`,
  `TaskCompleted` e `TeammateIdle`; um hook que termina com o código 2 bloqueia
  a ação e envia um retorno.

Atenção à aprovação de plano nas equipes de agentes: se você não alterou o modo
de permissão de um colega de equipe, o Claude Code aprova o plano dele assim que
a solicitação chega, sem que o líder o revise. Isso não é um ponto de aprovação
humano.

## Exemplo prático: subagentes do Claude Code
O exemplo constrói `python/cli` e `perl/cli` ao mesmo tempo. O orquestrador é a
sessão principal. Três arquivos de subagente guardam os papéis; um implementador
é executado uma vez por implementação, cada um em seu próprio worktree.

Coloque os três arquivos em `.claude/agents/` do projeto. O Claude Code os lê
sem reinicialização. O formato é o da
[página de papéis dos agentes](agents.md#an-example-role-file).

`.claude/agents/implementer.md` (o único papel que escreve, e que trabalha em seu
próprio worktree):

```markdown
---
name: implementer
description: Implements one Hello World task in its own Git worktree and commits it. Use once per task.
tools: Read, Write, Edit, Glob, Grep, Bash
model: sonnet
isolation: worktree
---

You implement one task. The delegation message names the language, the
category and the spec file. Start from `docs/templates/impl/` and follow
the script contract in `CONTRIBUTING.md`.

1. Change only the files of `languages/<language>/<category>/`.
2. Run `./install.sh`, then `./build.sh` if it exists, then `./run.sh --verify`
   in that folder.
3. Commit on your own branch when the folder is finished. Do not merge and
   do not push.
4. Report the branch name, the commit hash, the exact output of
   `./run.sh --verify` and any fact you left out because you found no source.
```

`.claude/agents/verifier.md` (não pode editar e relata a saída do próprio
script):

```markdown
---
name: verifier
description: Runs scripts/verify-all.sh for one implementation and reports the exact output. Use after the implementation is on the working branch.
tools: Read, Glob, Grep, Bash
model: sonnet
---

You run one check and report it. You do not edit files.

1. Run `scripts/verify-all.sh <language>/<category>` for the one
   implementation named in the delegation message.
2. Report the command, its exit status and its last 20 lines, copied exactly.
3. If it fails, say so and stop. Do not retry with other options and do not
   explain the failure away.
```

`.claude/agents/reviewer.md` (um contexto novo que não escreveu o código):

```markdown
---
name: reviewer
description: Reviews a diff against the spec in a fresh context. Use after verification passed.
tools: Read, Glob, Grep, Bash
model: sonnet
---

You review a change against the spec. You do not edit files.

1. Read the spec and the diff named in the delegation message.
2. For every "done when" line, say met or not met, with the file and line.
3. Check that each fact (year, designer, command) cites a source.
4. Report gaps that affect correctness first. Say "approved" only if there
   are none.
```

Preencha o [template de especificação](../../agentic/spec-template.md) uma vez
para cada implementação, por exemplo `~/specs/python-cli.md` e
`~/specs/perl-cli.md`. Em seguida, inicie o Claude Code a partir de uma branch de
trabalho do repositório (não a partir de `develop`) e dê ao orquestrador este
prompt, que é o usado no [teste](#situação-desta-página):

```text
Build two Hello World implementations, python/cli and perl/cli, from the spec
files ~/specs/python-cli.md and ~/specs/perl-cli.md.

1. Start one implementer subagent per spec, both at the same time. Each one
   works in its own worktree.
2. When both have reported a commit, merge the two branches they named into
   the current branch, one after the other, with `git merge --no-ff`.
3. Start the verifier subagent for python/cli. When it has reported, start it
   for perl/cli. Never run two verifiers at the same time.
4. Start the reviewer subagent with the spec files and the diff
   `git diff origin/develop...HEAD`.
5. Report each subagent's result and say whether `Hello, World!` was printed
   by the verifier's own run. Do not push anything.
```

Em uma sessão interativa, leia o plano antes da etapa 1 e cada diff antes da
etapa 2; esses são os pontos de aprovação 1 e 2. A etapa 5 termina com você, que
é o ponto de aprovação 3.

Execute-o de forma não interativa assim, a partir da branch de trabalho. A
entrada `Bash` permite que todo subagente execute comandos de shell; `git push`
continua negado, de modo que nenhum agente consegue publicar:

```sh
claude -p "$(cat ~/prompts/orchestrator.md)" \
  --add-dir ~/specs \
  --permission-mode dontAsk \
  --max-budget-usd 10 \
  --allowedTools Agent Read Write Edit Glob Grep Bash \
  --disallowedTools "Bash(git push*)"
```

Duas configurações importam aqui. `--permission-mode dontAsk` nega toda chamada
que não esteja permitida, e um subagente que encontra uma negação pode parar e
relatar em vez de concluir o trabalho (consulte o teste abaixo). O arquivo
`.claude/settings.json` do teste continha `{ "worktree": { "baseRef": "head" } }`;
assim, cada implementador partiu da branch de trabalho, e não da branch padrão
do remoto.

**O que o teste mostrou.** A execução descrita em "Situação desta página"
produziu estes resultados:

| Papel | Resultado |
|---|---|
| Dois implementadores, ao mesmo tempo | Dois commits, um por worktree (`833d9f7`, `317dae8`). Cada um executou `scripts/verify-all.sh` em sua própria pasta e passou |
| Orquestrador | Integrou as duas branches na branch de trabalho com `git merge --no-ff`, sem conflito |
| Verificador, uma execução após a outra | `python/cli` e `perl/cli` terminaram, cada um, com status 0 e imprimiram `1 passed, 0 failed` |
| Revisor, contexto novo | Aprovou `python/cli` com observações. **Não** aprovou `perl/cli`: seu README e seus scripts ainda diziam "verified in CI" sem uma execução bem-sucedida, o que viola a própria regra do repositório |

A recusa do revisor é o resultado útil. Os dois implementadores haviam passado
em `run.sh --verify`; somente um leitor com as regras do repositório e sem
interesse no trabalho percebeu a afirmação que nenhum script poderia verificar.

Três coisas não ocorreram como o prompt previa:

- **As duas primeiras execuções pararam em um comando negado.** Com uma lista de
  permissão de padrões `Bash(...)` nomeados, os dois implementadores esbarraram
  em uma chamada negada (uma cadeia de comandos com `cd`, uma busca na web,
  `perldoc`), não escreveram nenhum arquivo e relataram a negação. Eles não a
  contornaram. O orquestrador também não fez o trabalho deles e pediu uma
  decisão. Uma lista estreita demais é uma parada, não um início lento.
- **Cada worktree não tinha o trabalho do outro nem os pacotes do site.** Os
  implementadores não conseguiram executar `scripts/check-language.sh` porque os
  pacotes npm do site não estavam instalados em seus worktrees, e as
  verificações de links e de tabelas falharam em cada branch isolada porque cada
  uma não tinha a pasta da outra. Execute essas verificações depois da
  integração, na branch de trabalho.
- **O verificador não conseguiu provar que sua própria execução imprimiu a
  linha.** O `verify-all.sh` grava a saída do programa em `.verify/<name>.log`, e
  as execuções posteriores do revisor sobrescreveram os logs. Peça ao
  verificador o comando, o status de saída e o carimbo de data e hora do log, e
  impeça que o revisor execute as mesmas verificações de novo ao mesmo tempo.

Um orquestrador que tem diante de si o relatório do verificador e vê um "não
aprovado" do revisor não corrige o problema por conta própria. No teste, ele
parou e perguntou se devia devolver a implementação de `perl/cli` ao
implementador. Isso é o ponto de aprovação 3 funcionando como projetado.

## O que evitar
Estes pontos vêm da construção deste repositório com agentes; são experiência,
não afirmações de fornecedores. A [página do método](method.md#lessons-learned)
lista as lições de agente único. Com vários agentes, estas são as mais
importantes:

- **Dois agentes em um mesmo checkout.** Duas sessões em uma mesma pasta de
  trabalho trocaram a branch uma sob a outra. Dê um worktree a cada agente.
- **Mais agentes do que o provedor permite.** Cinco agentes Opus ao mesmo tempo
  causaram erros de limite de taxa, e uma execução parou com trabalho ainda não
  commitado. Dois agentes ao mesmo tempo é o limite neste repositório, e o
  modelo maior só é usado onde é necessário.
- **Arquivos temporários em uma pasta que uma execução apaga.** A pasta
  temporária de uma execução foi removida quando a execução terminou. Faça commit
  após cada seção e guarde as anotações onde a execução não as apaga.
- **Verificadores em paralelo.** Duas execuções de verificação iniciaram
  servidores na mesma porta, e as execuções desktop disputaram a tela, de modo
  que programas corretos falharam. Uma verificação por vez.
- **Acreditar em um relatório.** Quando um subagente diz "concluído", isso é uma
  descrição. Aceite uma tarefa quando uma execução do verificador tiver impresso
  `Hello, World!` nesta sessão.
- **Um revisor que pode editar.** Um revisor que corrige o que encontra deixou de
  ser um revisor. Deixe `Write` e `Edit` fora de seu `tools`.
- **Uma equipe onde um agente bastaria.** Mais agentes significam mais tokens e
  mais passagens de trabalho. Acrescente um papel somente quando ele resolver um
  dos três problemas de [Comece com um agente](#comece-com-um-agente).
- **Integrar sem uma pessoa.** Qualquer agente que possa fazer push pode publicar
  um erro. Deixe `git push` fora da lista de permissões.

## Situação desta página
Verificado em 2026-11-24 na máquina de desenvolvimento do repositório (macOS
Intel), com o Claude Code 2.1.314, já instalado e com login feito.

| Etapa | Situação |
|---|---|
| Ler as páginas de subagentes, worktrees, equipes de agentes e mensagens entre sessões e a orientação de design | Concluída |
| Três arquivos de papéis, um prompt de orquestrador, dois implementadores em worktrees paralelos, dois verificadores um após o outro, um revisor | Testada, passou na terceira execução; veja a tabela acima |
| As duas primeiras execuções com uma lista de permissão nomeada de padrões `Bash(...)` | Testada, parou em comandos negados (veja acima) |
| Equipes de agentes (`CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS`) | Não testada: experimental e não usada por esta página |
| Mensagens entre sessões | Não testada: a página informa o que a documentação diz |
| `claude --worktree` e subagentes aninhados | Não testada; conforme a documentação |
| Subagentes ou agentes paralelos em outras ferramentas | Não testada e não descrita |

**O teste.** Um clone separado do repositório, fora da cópia de trabalho, teve
`languages/python/cli` e `languages/perl/cli` removidos e os três arquivos de
papéis e a configuração `baseRef` registrados em commit. O prompt do
orquestrador acima foi executado uma vez por meio de `claude -p` com as flags
mostradas. Terminou com o código de saída 0 após 7 turnos do orquestrador e cerca
de 2 minutos e 45 segundos. O Claude Code informou um custo estimado de US$ 1,09
para essa execução e cerca de US$ 0,90 para as duas execuções anteriores que
pararam. A Anthropic chama esses valores de estimativas que podem diferir da
fatura. Como a remoção foi um commit, os implementadores puderam restaurar as
pastas antigas a partir do histórico do Git; assim, o teste mostra os agentes e
as passagens de trabalho, e não como eles escrevem uma implementação do zero. O
guia de agente único do [Claude Code](tools/claude-code.md#status-of-this-guide)
traz esse teste. O clone foi apagado depois. Nada foi enviado por push.

## Fontes
Todas as páginas foram lidas em 2026-11-24.

| Afirmação | Fonte |
|---|---|
| Subagentes: janela de contexto, prompt de sistema e lista de ferramentas próprios; com o que um subagente começa; `isolation: worktree`; subagentes nomeados e mensagens; profundidade de aninhamento e `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH`; 20 subagentes simultâneos e `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`; padrões de cadeia e paralelo; conversa principal ou subagentes | Anthropic, Create custom subagents: <https://code.claude.com/docs/en/sub-agents.md> |
| `--worktree`, caminho do worktree e nome da branch, `isolation: worktree`, limpeza, `worktree.baseRef`, checkout novo, `.worktreeinclude`, arquivos de instruções em worktrees de subagentes | Anthropic, Run parallel sessions with worktrees: <https://code.claude.com/docs/en/worktrees.md> |
| Equipes de agentes: experimentais e desativadas por padrão, comparação com subagentes, sobrecarga, aprovação de plano, hooks, limites, evitar conflitos de arquivos | Anthropic, Orchestrate teams of Claude Code sessions: <https://code.claude.com/docs/en/agent-teams.md> |
| Mensagens entre sessões: somente texto, entrega, permissões permanecem por sessão | Anthropic, Message your other Claude Code sessions: <https://code.claude.com/docs/en/cross-session-messaging.md> |
| A solução mais simples primeiro; padrão orquestrador-trabalhadores (publicado em 2024-12-19; a página observa que boa parte de suas ferramentas mudou desde então) | Anthropic, Building effective agents: <https://www.anthropic.com/research/building-effective-agents> |
| Modo de plano, hooks versus prompts, sessões paralelas, revisão com um subagente | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |

Os pontos de aprovação, a lista "o que evitar" e o exemplo prático são
recomendações e experiência deste projeto e não têm fonte externa.
