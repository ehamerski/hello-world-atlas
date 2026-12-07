---
source: languages/racket/cli/README.md
source_sha: 103b5a70a58c33f0231361ac23256a57614e7f98
---
# Racket · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Racket](../README.md)

## O que é
Um programa de linha de comando que imprime exatamente `Hello, World!` e uma quebra de linha,
e em seguida termina. O programa tem duas linhas: a linha de linguagem `#lang racket/base`
e uma expressão, `(displayln "Hello, World!")`.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Racket (`racket`), Minimal Racket, variante CS | 9.3 | o programa que compila e executa o `hello.rkt` [1][8] |
| `curl` e `shasum` | as versões que acompanham o macOS | o `install.sh` baixa o tarball do Racket e verifica seu digest SHA-256 |

O Minimal Racket "includes just enough of Racket that you can use raco pkg to
install more" [1] (tradução livre: "inclui apenas o suficiente do Racket para que seja possível usar raco pkg para instalar mais"). Ele basta para este programa.

## Início rápido
```sh
./install.sh   # check / install Racket under ~/.local/racket-9.3 (asks before downloading)
./run.sh       # run it
```
Não há `build.sh`. O Racket compila um módulo em memória ao executá-lo
(veja [Por que não há etapa de compilação](#por-que-não-há-etapa-de-compilação)).

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `racket-env.sh` | É carregado (sourced) pelos demais scripts. Fixa a versão, a URL de download, o digest SHA-256 e a pasta de instalação, e coloca a pasta `bin` do Racket no `PATH` apenas para o script em execução. | Um único lugar guarda a versão e o digest. O `PATH` do seu shell permanece inalterado. |
| `install.sh` | Procura o `racket` em `~/.local/racket-9.3/racket/bin`. Se ele não existir, pergunta, baixa o tarball oficial com o `curl`, verifica o digest SHA-256 com `shasum -a 256` e o descompacta. Nunca usa `sudo`. | O programa não executa sem o Racket. A verificação do digest comprova que o arquivo é o que o projeto lista. |
| `run.sh` | Executa `racket hello.rkt`. `--verify` faz o mesmo, porque um programa cli termina por conta própria. | Um único comando para os estudantes, com uma explicação do que acontece. |

O projeto Racket publica o digest SHA-256 de cada arquivo em sua página de
lançamento [1]. O `install.sh` verifica o tarball baixado contra esse digest, e a verificação
imprimiu `OK` na execução abaixo. O projeto não publica um arquivo de assinatura
separado para o tarball nessa página, portanto o digest é a única verificação.
O `install.sh` descompacta em `~/.local/racket-9.3/racket/`, porque o tarball
contém uma pasta chamada `racket`.

## Estrutura de pastas
```text
cli/
├── README.md       this file
├── install.sh      checks / installs Racket
├── racket-env.sh   version, URL, digest, and install folder (sourced, not run)
├── run.sh          runs the program
└── hello.rkt       the program (two lines plus teaching comments)
```
Um único arquivo `.rkt` com uma linha `#lang` é um programa Racket completo. Um
projeto maior coloca vários módulos em uma pasta e os carrega com
`require` [4].

## Passo a passo
Abra o [`hello.rkt`](hello.rkt) ao lado desta lista.

1. **Comentários.** Uma linha que começa com `;` é um comentário. Scheme e Lisp
   usam o mesmo símbolo. Python e Ruby usam `#`, e C, Java e Go usam
   `//`.
2. **`#lang racket/base`** nomeia a linguagem do módulo. Todo arquivo Racket
   é um módulo, e a primeira linha diz qual linguagem ele usa [3]. A
   linguagem `racket` é a variante completa. O Racket Guide chama
   `racket/base` de "the smaller" (tradução livre: "a menor") [3]. Um Hello World precisa apenas dessa.
3. **Sem `main` e sem importação.** O Racket executa o módulo de cima para baixo, como
   Python e Ruby executam um arquivo. C, Java, C# e Go precisam de uma função `main`.
4. **Uma chamada é uma lista entre parênteses.** `(displayln "Hello, World!")` coloca
   o nome da função primeiro e depois os argumentos. A maioria das linguagens escreve
   `function(argument)`. O Racket move a função para dentro dos parênteses.
5. **`displayln`** é "the same as `(display datum out)` followed by
   `(newline out)`" [2] (tradução livre: "o mesmo que `(display datum out)` seguido de
   `(newline out)`"); portanto, imprime o texto e uma quebra de linha na saída
   padrão. A referência diz: "For a closer analog to println in other
   languages, use displayln" [2] (tradução livre: "Para um análogo mais próximo de println em outras
   linguagens, use displayln"). Diferentemente do `printf` do C, ele não precisa de `\n`.
6. **A string** é impressa sem as aspas, porque `display`
   mostra o próprio texto. `write` mantém as aspas [2].

Compare com as outras categorias em [../README.md](../README.md#comparing-the-categories).

### Por que não há etapa de compilação
`racket hello.rkt` executa o arquivo: quando o primeiro argumento de linha de comando
não é uma flag, o Racket acrescenta a flag `-u`, que requer o arquivo como um script
[7]. O Racket Guide diz que `racket sort.rkt` "runs the "sort.rkt"
program and automatically loads and compiles required modules" [4]
(tradução livre: "executa o programa "sort.rkt" e carrega e compila automaticamente os módulos necessários"). O
código compilado permanece em memória. Uma linguagem compilada como C precisa de um
`build.sh` que gere um executável antes que o `run.sh` possa iniciá-lo.

O Racket também tem uma etapa de compilação antecipada. `raco make hello.rkt` compila o
módulo e suas dependências para arquivos em uma pasta `compiled`, e
`racket hello.rkt` passa então a usar esses arquivos quando eles existem [4][5]. O
Guide a recomenda quando a compilação a partir do código-fonte demora demais, o que
não é o caso deste programa [4]. Esta implementação não a usa, portanto
não tem `build.sh`.

O Minimal Racket não inclui o comando `raco make`. Na instalação nova do
Minimal Racket 9.3 usada aqui, `raco help` lista apenas `link`,
`pkg` e `setup`, e `raco make hello.rkt` imprime
`raco: Unrecognized command: make`. Depois que o pacote `compiler-lib` foi
instalado com `raco pkg install compiler-lib` [6], `raco make hello.rkt`
criou `compiled/hello_rkt.zo` e `compiled/hello_rkt.dep`, e
`raco help` passou a listar também `make` e `exe`.

## Por que esta toolchain
- **O programa `racket`** é a implementação de referência, do projeto
  Racket (racket-lang.org). A página de download lista o lançamento, 9.3
  (agosto de 2026), e um digest SHA-256 por arquivo [1].
- **O Minimal Racket** "includes just enough of Racket that you can use
  `raco pkg` to install more" [1] (tradução livre: "inclui apenas o suficiente do Racket para que seja possível usar `raco pkg` para instalar mais"), enquanto a distribuição completa inclui
  o DrRacket [1][9]. Este programa não precisa de nenhum dos dois. O que falta no Minimal Racket: o
  toolkit de GUI `racket/gui/base` pertence ao pacote `gui-lib` [10], e
  na instalação do Minimal Racket 9.3 usada aqui
  `racket -l racket/gui/base -e '(void)'` falha com
  `cannot open module file`. Por isso esta linguagem tem apenas uma implementação
  `cli`.
- **A variante CS** é a implementação padrão desde o Racket 8.0. Ela
  "uses Chez Scheme as its core compiler and runtime system" [8]
  (tradução livre: "usa o Chez Scheme como seu compilador e sistema de runtime principais"). O
  nome do arquivo do instalador termina em `-cs`, e `racket --version` imprime
  `Welcome to Racket v9.3 [cs].`
- **Um tarball na sua pasta pessoal** não precisa de gerenciador de pacotes nem de `sudo`.
  O arquivo `x86_64-macosx` executa no macOS Intel [1].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-12) | Racket 9.3 [cs], Minimal Racket, tarball `racket-minimal-9.3-x86_64-macosx-cs.tgz`, baixado e verificado com o digest SHA-256 da página de lançamento [1]. Executado a partir de um shell limpo com `env -i` e instalado em uma pasta vazia. O projeto Racket informou em outubro de 2026 que os binários para macOS das versões 8.12 a 9.3 assinados com um certificado possivelmente comprometido deixarão de funcionar quando a Apple o revogar, e recomenda instalar os binários atuais a partir da página de download [11]. O `install.sh` baixa o arquivo atual. |
| macOS Apple Silicon | ⚠️ não verificado | A página de lançamento lista um tarball `aarch64-macosx` separado [1]. O `install.sh` para e indica a página de download. |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | O `install.sh` para e indica a página de download. O comando `racket hello.rkt` é o mesmo. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` descompacta apenas o tarball para macOS Intel. Pegue o instalador para Linux na página de lançamento [1] e execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` baixa o Racket apenas para macOS e Linux e para no Windows. A página de lançamento lista um instalador para Windows [1]. O comando `racket hello.rkt` é o mesmo em um terminal. Depois da instalação, execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
Execute este comando nesta pasta (saída de uma execução em 2026-11-12; `./run.sh
--verify` imprime as mesmas linhas e termina com status 0):
```sh
./run.sh
```
O script imprime primeiro a sua explicação (linhas que começam com `==>` e
linhas `WHY:` recuadas), e depois a saída do programa:
```text
==> Run the program
    WHY: 'racket hello.rkt' starts Racket, which compiles the module in memory and runs it.
Hello, World!
```
O comando `racket hello.rkt` sozinho imprime apenas a última linha.

## Fontes
1. Racket 9.3 download page (Minimal Racket, installers, and SHA-256 digests). Racket project. <https://download.racket-lang.org/releases/9.3/> (acessado em 2026-11-12)
2. Racket Reference, section 13.5 "Writing" (`display`, `displayln`, `write`). Racket project. <https://docs.racket-lang.org/reference/Writing.html> (acessado em 2026-11-12)
3. The Racket Guide, chapter 1 "Welcome to Racket" (`#lang`, `racket/base`). Racket project. <https://docs.racket-lang.org/guide/intro.html> (acessado em 2026-11-12)
4. The Racket Guide, section 6.1 "Module Basics" (`racket sort.rkt`, `raco make`, `require`). Racket project. <https://docs.racket-lang.org/guide/module-basics.html> (acessado em 2026-11-12)
5. raco make: Compiling Source to Bytecode. Racket project. <https://docs.racket-lang.org/raco/make.html> (acessado em 2026-11-12)
6. raco pkg: Racket Package Manager, section "raco pkg install". Racket project. <https://docs.racket-lang.org/pkg/cmdline.html> (acessado em 2026-11-12)
7. Racket Reference, chapter 18 "Running Racket" (command-line flags). Racket project. <https://docs.racket-lang.org/reference/running-sa.html> (acessado em 2026-11-12)
8. Racket Reference, section 1.5 "Implementations" (CS and BC). Racket project. <https://docs.racket-lang.org/reference/implementations.html> (acessado em 2026-11-12)
9. Racket, the programming language (home page). Racket project. <https://racket-lang.org/> (acessado em 2026-11-12)
10. The Racket Graphical Interface Toolkit (package `gui-lib`). Racket project. <https://docs.racket-lang.org/gui/> (acessado em 2026-11-12)
11. Security incident and signing keys (racket-lang blog, October 2026). Racket project. <https://blog.racket-lang.org/2026/10/infrastructure-compromise.html> (acessado em 2026-11-12)
