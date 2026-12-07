---
source: languages/dbase/cli/README.md
source_sha: 1c89da0664b20757510842584a928c87f558b442
---
# dBASE · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [dBASE](../README.md)

> 🔶 **Solução de compromisso:** o dBASE III Plus é um software proprietário para DOS, por isso **não é executado aqui**.
> O programa é código compatível com o dBASE III, compilado e executado pelo **Harbour 3.2.0** (um
> compilador xBase de código aberto). Estudantes que possuam uma licença do dBASE III Plus podem executar o original no DOSBox (ver a visão geral da linguagem).

## O que é
Um programa de linha de comando, em sintaxe `.prg` compatível com o dBASE III, que imprime uma linha:
`Hello, World!`. O Harbour o compila, passando por C, para `build/hello`.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Harbour (`hbmk2`, `harbour`) | 3.2.0 (versão oficial do código-fonte [4], SHA-256 verificado, compilado com `make`) | compila o `hello.prg` |
| Compilador C (Apple clang) e `make` | das Command Line Tools | o Harbour gera C e o compila com eles |
| `curl`, `shasum` | ferramentas do sistema macOS | baixam e verificam o código-fonte do Harbour |

## Início rápido
```sh
./install.sh   # check / install Harbour 3.2.0 (asks before building it)
./build.sh     # compile hello.prg to build/hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o `hbmk2`. Se ele estiver ausente, baixa o Harbour 3.2.0, confere o seu digest SHA-256, compila-o com `make` e o instala em `~/.local/harbour-3.2.0` (sem sudo) | O Harbour é o compilador de código aberto que executa o código no estilo dBASE |
| `build.sh` | Executa `hbmk2 -obuild/hello -gtstd hello.prg` | `-obuild/hello` (junto, sem espaço) define a saída; `-gtstd` vincula o driver de terminal de console padrão |
| `run.sh` | Executa `build/hello`. `--verify` faz a mesma verificação e encerra | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e encerre |
| `harbour-env.sh` | Define a versão, o digest e a pasta de instalação, e coloca o Harbour no `PATH` (carregado com `source`, não executado) | compartilhado pelo `install.sh` e pelo `build.sh` |

## Estrutura de pastas
```text
cli/
├── README.md        this file
├── install.sh       checks / builds Harbour 3.2.0
├── harbour-env.sh   version, SHA-256 digest, install folder (sourced)
├── build.sh         compiles hello.prg with hbmk2
├── run.sh           runs build/hello
├── hello.prg        the program (dBASE III-compatible)
└── build/           generated files, ignored by git
```
Referência de estrutura: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).

## Passo a passo
O `hello.prg`, em ordem:

1. **Linhas que começam com `*`** são comentários no dBASE III. O cabeçalho diz o que o
   programa faz e onde a solução de compromisso é declarada.
2. **`?? "Hello, World!"`** escreve o texto na posição atual, **sem quebra de
   linha**. `?` (um ponto de interrogação) começa uma nova linha primeiro e depois escreve [5].
3. **`?`** sozinho escreve o fim de linha [5], de modo que a saída é exatamente uma linha.
   Isso foi verificado: os bytes de saída são `Hello, World!` e um avanço de linha (line feed).
4. **`RETURN`** encerra o programa. Um arquivo `.prg` é uma lista de comandos executados
   de cima para baixo, por isso não é necessária uma função `main`.

Diferença em relação às outras linguagens deste repositório: a saída é um comando (`?`), não
uma chamada de função (`print`).

## Por que esta toolchain
- **dBASE III Plus** (Ashton-Tate) é o dialeto que esta pasta tem como alvo. A Ashton-Tate
  o chama de sucessor do dBASE III, que foi lançado pela primeira vez em junho de 1984 [1]. Ele é
  proprietário, por isso este repositório não o executa.
- **Harbour** é um compilador de código aberto para a linguagem xBase e seus comandos. Ele
  é compatível com os compiladores Clipper [2], e o Clipper compilava programas
  dBASE III Plus em programas para DOS [6]. Sua licença
  está no `LICENSE.txt` do arquivo do código-fonte.
- **DOSBox** executa programas DOS em outros sistemas. Um estudante que possua uma licença
  do dBASE III Plus pode instalá-lo no DOSBox para executar o original. Este repositório não testa
  esse caminho [3].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | `install.sh` (Harbour já presente), `build.sh`, `run.sh --verify` |
| macOS Apple Silicon | ⚠️ não verificado | a compilação do código-fonte deve ser a mesma; não executado |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | o `install.sh` compila a partir do código-fonte com `make` e `build-essential`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, a compilação não terminou dentro do limite de 300 s por etapa. Instale as ferramentas de compilação com `sudo apt-get install build-essential`, depois execute `./install.sh` e `./run.sh`; o código-fonte do Harbour vem de [4]. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | o `install.sh` para e aponta para a versão oficial do Harbour para Windows; o dBASE III Plus original é software para DOS. O Harbour publica seu código-fonte e seus arquivos de release em [4]. No WSL, siga a linha do Linux; em seguida, execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
`./run.sh` (depois de `./build.sh`) imprime uma linha e encerra com status 0:
```text
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. Ashton-Tate. "dBASE III PLUS Product Background", press background, 1986-07-01. Computer History Museum, catalog number 102762813. <https://archive.computerhistory.org/resources/access/text/2017/01/102762813-05-01-acc.pdf> (acessado em 2026-11-20)
2. Harbour project home page (xBase compiler; compatibility with Clipper compilers). Harbour project. <https://harbour.github.io/> (acessado em 2026-11-20)
3. DOSBox, an x86 emulator with DOS. DOSBox project. <https://www.dosbox.com/> (cópia arquivada de 2026-11-16: <https://web.archive.org/web/20261116214648/https://www.dosbox.com/>) (acessado em 2026-11-20)
4. Harbour 3.2.0 source release (build instructions, `hbmk2` options). Harbour project, GitHub. <https://github.com/harbour/core/releases/tag/v3.2.0> (acessado em 2026-11-10)
5. Harbour Reference Guide: Clipper 5.3 (`?` and `??`). Harbour project. <https://harbour.github.io/doc/clc53.html> (acessado em 2026-11-20)
6. Martel, J.-P. "A personal History of dBASE". The dBASE Developers Bulletin, `dbase.com`. <https://www.dbase.com/Knowledgebase/dbulletin/bu03hist.htm> (acessado em 2026-11-20)
