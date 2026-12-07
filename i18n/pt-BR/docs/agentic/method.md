---
source: docs/agentic/method.md
source_sha: aa29a129d144b43c493b48b2ff4f0bc31f23e571
---
# O método agêntico

Esta página descreve o processo que produziu as implementações deste
repositório, tornado geral para que o leitor possa aplicá-lo a qualquer
linguagem e categoria com qualquer ferramenta de programação com IA. O
processo tem seis etapas, e uma pessoa decide ao final de cada uma delas. Ele
não depende de um fornecedor: cada etapa funciona com uma janela de chat, uma
extensão de IDE, um agente de linha de comando ou um agente na nuvem.

- [O método em resumo](#o-método-em-resumo)
- [As seis etapas](#as-seis-etapas)
- [Por que a etapa de verificação é um script](#por-que-a-etapa-de-verificação-é-um-script)
- [Lições aprendidas](#lições-aprendidas)
- [O que dizem as orientações atuais dos fornecedores](#o-que-dizem-as-orientações-atuais-dos-fornecedores)
- [Fontes](#fontes)

## O método em resumo
O agente nunca decide sozinho o que construir nem se o resultado é bom.
Uma pessoa registra por escrito o que se deseja (a **especificação**), o
agente propõe como fazer (o **plano**), o plano é dividido em **tarefas**
pequenas, o agente **implementa** uma tarefa, um script **verifica** o
resultado e uma **revisão** compara o resultado com a especificação. Uma
pessoa aprova a saída de cada etapa antes que a seguinte comece. Essa pessoa
é chamada de **ponto de aprovação (gate)**.

![Seis caixas em sequência: especificação, plano, tarefas, implementação, verificação, revisão. Um ponto de aprovação humano segue cada caixa. Uma seta leva da verificação e da revisão de volta à implementação.](method-flow.svg)

*O círculo com um G é um ponto de aprovação (gate): o momento em que uma pessoa aprova a saída de uma etapa antes que a seguinte comece.*

*O círculo com um G é um ponto de aprovação (gate): o momento em que uma pessoa aprova a saída de uma etapa antes que a seguinte comece.*

## As seis etapas
| Etapa | Entrada | Saída | Ponto de aprovação: a pessoa confere que |
|---|---|---|---|
| 1. Especificação | O desejo: uma linguagem, uma categoria (`cli`, `desktop`, `web`, `web-<frontend>`, `mobile-<platform>`), um sistema operacional, uma preferência de toolchain e restrições | Uma especificação escrita com uma condição de conclusão ("done when") | A especificação diz o que significa estar concluído e lista o que está fora do escopo |
| 2. Plano | A especificação e o repositório existente | Um plano: os arquivos a criar, a toolchain, a ordem do trabalho, os riscos | O plano cobre todos os itens da especificação, e nada além deles |
| 3. Tarefas | O plano | Tarefas pequenas, cada uma com sua própria condição de aceitação | Cada tarefa pode ser concluída e conferida isoladamente |
| 4. Implementação | Uma tarefa, o arquivo de instruções e os modelos | Uma alteração em uma cópia de trabalho separada | A alteração permanece dentro da tarefa |
| 5. Verificação | A alteração | A saída de um script que instala, compila e executa o programa | O script foi executado e terminou com status 0 |
| 6. Revisão | O diff e a especificação | Uma lista de lacunas ou a aprovação | Todos os itens da especificação são atendidos, e toda afirmação tem uma fonte |

Três regras valem para todas as etapas:
- **Uma tarefa fica ativa por vez.** A tarefa seguinte começa depois que a
  anterior é revisada e integrada.
- **A condição de conclusão ("done when") é escrita antes de o trabalho
  começar.** Assim, o agente tem um alvo, e o revisor tem uma medida.
- **O agente lê arquivos, não a memória.** Tudo o que o agente precisa
  (o contrato dos scripts, os modelos, a especificação) está no repositório;
  por isso, uma nova sessão pode continuar de onde a anterior parou.

### Etapa 1: especificação
A especificação é um arquivo curto que reúne as entradas. Neste repositório,
as entradas são a linguagem, a categoria, o sistema operacional, a toolchain
e as restrições (por exemplo, "sem acesso à rede em tempo de execução"). A
condição de conclusão ("done when") já está fixada pelo repositório:
`run.sh --verify` deve terminar por conta própria e imprimir `Hello, World!`.
Consulte [`docs/templates/impl/`](../templates/impl/README.md) para ver os
arquivos que uma implementação deve conter e a pasta
[`agentic/`](../../agentic/README.md) para ver um modelo de especificação e
um prompt para cada etapa.

### Etapa 2: plano
O agente lê a especificação e o repositório e, em seguida, propõe um plano
sem alterar nenhum arquivo. Uma pessoa lê o plano antes de existir qualquer
código. Corrigir um plano errado custa alguns minutos; corrigir código errado
custa mais.

### Etapa 3: tarefas
Cada tarefa produz uma alteração revisável, por exemplo uma pasta de
implementação. Uma tarefa declara sua condição de aceitação e os arquivos que
pode tocar.

### Etapa 4: implementação
O agente trabalha em uma cópia de trabalho separada do repositório (um
worktree do Git, veja [Lições aprendidas](#lições-aprendidas)), partindo dos
modelos e seguindo o contrato dos scripts: `install.sh`, `build.sh` (para
linguagens compiladas), `run.sh` e um README. O agente faz commit após cada
parte concluída do trabalho.

### Etapa 5: verificação
A conferência é um script, não uma opinião. Veja a próxima seção.

### Etapa 6: revisão
Uma pessoa, ou um segundo agente iniciado em uma sessão nova, compara o diff
com a especificação. A revisão pergunta se cada requisito é atendido e se
cada fato (um ano, um projetista, um comando da documentação da toolchain)
vem de uma fonte que foi lida. Um revisor que não escreveu o código tem
menos probabilidade de compartilhar os pontos cegos de quem o escreveu.

## Por que a etapa de verificação é um script
Um agente que informa "concluído" está descrevendo o próprio trabalho. Um
script que termina com um status o está medindo. Este repositório usa
[`scripts/verify-all.sh`](../../scripts/verify-all.sh), que executa
`install.sh`, `build.sh` e `run.sh --verify` para uma implementação ou para
todas. Ele só passa quando todas as etapas terminam com status 0 e a saída
contém `Hello, World!`. O mesmo script é executado na máquina de quem
contribui e nos workflows de CI opcionais.

## Lições aprendidas
Estas lições vêm da construção deste repositório com agentes. São
observações deste projeto, não afirmações de fornecedores.

| Lição | O que aconteceu | O que fazer |
|---|---|---|
| **Uma tarefa por vez** | Com várias tarefas abertas ao mesmo tempo, ficou mais difícil saber qual alteração pertencia a qual revisão | Concluir e integrar uma tarefa antes de iniciar a seguinte; encadear tarefas dependentes para que cada uma espere a anterior |
| **Worktrees para trabalho em paralelo** | Duas sessões em um mesmo checkout trocaram a branch uma sob a outra | Dar a cada agente seu próprio worktree do Git em sua própria branch. Um worktree novo não tem dependências instaladas nem outros arquivos ignorados; por isso, execute a etapa de instalação nele |
| **Pontos de salvamento** | Uma tarefa longa que foi interrompida perdeu todas as alterações que não tinham sofrido commit | Fazer commit após cada seção concluída e manter arquivos temporários fora das pastas que uma execução apaga |
| **Limites de taxa** | Muitos agentes executados ao mesmo tempo fizeram o provedor responder com erros de limite de taxa, e o trabalho parou | Executar no máximo dois agentes ao mesmo tempo e reservar o modelo maior apenas para onde ele é necessário |
| **Conflitos de porta entre verificadores em paralelo** | Duas execuções de verificação iniciaram servidores web na porta padrão 8080, e as execuções de aplicações desktop disputaram a mesma tela, de modo que programas corretos falharam | Executar uma verificação por vez. Os servidores web leem a porta da variável `PORT`; assim, uma segunda execução pode usar outra porta |
| **Nunca confiar em "concluído" sem `--verify`** | O relato de uma tarefa concluída é a descrição que o próprio agente faz do seu trabalho; apenas o script mostra se o programa executa | Aceitar uma tarefa somente quando `run.sh --verify` imprimiu `Hello, World!` na sessão atual e anexar a saída dele à revisão |

## O que dizem as orientações atuais dos fornecedores
Antes de esta página ser escrita, foram lidas as orientações oficiais
vigentes de três fornecedores. As práticas abaixo aparecem nos três, e o
método descrito acima as segue. As fontes estão na seção
[Fontes](#fontes).

- **Escreva uma tarefa específica com uma condição de conclusão ("done
  when").** A Anthropic recomenda um prompt específico; a OpenAI recomenda
  contexto mais uma condição "Done when"; o GitHub descreve uma tarefa ideal
  como um problema claro, critérios de aceitação completos e os arquivos a
  alterar.
- **Planeje primeiro para trabalhos complexos.** A Anthropic recomenda
  conversar sobre a abordagem antes de programar; a OpenAI oferece um modo
  Plan; o GitHub recomenda pesquisa e planejamento antes de um pull request.
- **Dê ao agente uma verificação que ele possa executar.** A Anthropic
  afirma que, sem uma verificação de passou ou falhou, "looks done" é tudo o
  que o agente tem (tradução livre: "parece concluído").
  A OpenAI recomenda testes, verificações e `/review`; o GitHub recomenda
  instalar as dependências antes de o agente começar, para que ele possa
  compilar e testar.
- **Mantenha curto o arquivo de instruções.** A Anthropic e a OpenAI
  aconselham que um arquivo curto e preciso é mais útil do que um longo, e
  que procedimentos repetidos passem para skills.
- **Aplique regras rígidas fora do prompt.** A Anthropic distingue as
  instruções que o modelo pode ignorar das regras que o programa aplica
  sempre, como hooks e regras de permissão.
- **Use um worktree por sessão em paralelo.** A Anthropic e a OpenAI
  recomendam essa prática.
- **Comece pelo simples.** A orientação de design da Anthropic recomenda a
  solução mais simples que funcione e mais complexidade somente quando
  necessário.

## Fontes
Todas as páginas foram lidas em 2026-11-24.

| Afirmação | Fonte |
|---|---|
| Prompt específico; planejar primeiro; `CLAUDE.md` curto; verificação a executar; revisão em relação à especificação; hooks versus prompts; sessões em paralelo em worktrees | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |
| Condição "Done when"; modo Plan; `AGENTS.md`; `/review`; erros comuns (sem worktrees, permissão total cedo demais) | OpenAI, Codex best practices: <https://learn.chatgpt.com/guides/best-practices.md> |
| Tarefas claras e bem delimitadas; critérios de aceitação; pesquisa e planejamento antes de um pull request; dependências instaladas antes de o agente começar | GitHub, best practices for Copilot cloud agent: <https://docs.github.com/en/copilot/tutorials/cloud-agent/get-the-best-results> |
| Solução mais simples primeiro; workflows e agentes | Anthropic, Building effective agents (publicado em 2024-12-19): <https://www.anthropic.com/research/building-effective-agents> |

As lições da seção anterior são a experiência deste projeto e não têm fonte
externa.
