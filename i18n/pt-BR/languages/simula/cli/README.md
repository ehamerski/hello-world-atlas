---
source: languages/simula/cli/README.md
source_sha: bbdb9011d1e124457cd8d7c5d392807d147d9c85
---
# Simula · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Simula](../README.md)

## O que é
Um programa de linha de comando, escrito em Simula 67, que imprime uma linha:
`Hello, World!`. O GNU Cim o compila para C, e o compilador C gera um
programa nativo (`build/hello`). O Simula 67 é a versão do Simula que
introduziu classes e herança (ver a [visão geral da linguagem](../README.md)).

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| GNU Cim (compilador de Simula 67) | 5.1 (tarball de ftp.gnu.org, SHA-256 verificado) | compila o `hello.sim` para C |
| Compilador C (`cc`, `gcc` ou clang) | Apple clang das Command Line Tools | o `cim` o chama para gerar o programa |
| `make` | das Command Line Tools | compila o GNU Cim uma vez |
| `curl`, `shasum` | ferramentas do sistema macOS | baixam e verificam o tarball do GNU Cim |

## Início rápido
```sh
./install.sh   # check / install GNU Cim 5.1 (asks before building it)
./build.sh     # compile hello.sim to build/hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Procura o `cim` em `$CIM_PREFIX`. Se ele estiver ausente, baixa o GNU Cim 5.1, confere o seu digest SHA-256 e então executa `./configure`, `make` e `make install` (sem sudo) | O Simula precisa de um compilador; este é o do próprio projeto GNU, compilado a partir do seu código-fonte oficial |
| `build.sh` | Copia o `hello.sim` para `build/` e executa lá `cim -o hello hello.sim` | O `cim` grava `hello.c` e `hello.o` ao lado do arquivo de entrada, por isso o trabalho acontece em `build/` e a pasta do código-fonte fica limpa |
| `run.sh` | Executa `build/hello`. `--verify` faz a mesma verificação e encerra sozinho (o programa termina após uma linha) | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e encerre |
| `cim-env.sh` | Define a versão, o digest SHA-256, a URL e a pasta de instalação (carregado com `source`, não executado) | as mesmas configurações são compartilhadas pelo `install.sh` e pelo `build.sh` |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks / builds GNU Cim 5.1 into $CIM_PREFIX
├── cim-env.sh     version, SHA-256 digest, install folder (sourced)
├── build.sh       compiles hello.sim with `cim` (in build/)
├── run.sh         runs build/hello
├── hello.sim      the program (Simula 67, GNU Cim dialect)
└── build/         generated files, ignored by git
```
Referência de estrutura: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).

## Passo a passo
O `hello.sim` tem três partes:

1. **Um comentário.** `comment ... ;` vai até o próximo ponto e vírgula, por isso o
   texto do cabeçalho não pode conter um. A Common Base do Simula 67 define essa
   convenção (relatório NR 743, seção "Comment conventions").
2. **Um bloco.** `begin ... end;` delimita as instruções, como no ALGOL 60
   (a linguagem na qual o Simula foi construído). Não há função `main`; o
   próprio bloco é o programa.
3. **Dois procedimentos de saída.** `outtext("Hello, World!")` escreve o texto
   sem terminar a linha; `outimage` termina a linha. Ambos vêm da
   Common Base do Simula 67 (relatório NR 743, procedimento `outtext`).

Diferenças em relação às outras linguagens deste repositório: não há `print`
nem `printf`; a saída passa pelos procedimentos da Common Base, e as
instruções são separadas por ponto e vírgula.

## Por que esta toolchain
- O **GNU Cim** é o compilador de Simula do projeto GNU (página do projeto:
  https://www.gnu.org/software/cim/cim.html). Seu código-fonte tem licença GPL-2.0
  e é publicado no servidor do GNU, e é por isso que o `install.sh` o baixa
  de lá e confere o digest.
- O **Portable Simula Revisited** é uma alternativa baseada em Java. Sua versão
  R21 (Simula-2.0, para Java 21 a 25) foi testada em 2026-11-02 e funciona com `-noexec`,
  `-output <absolute path>` e `-SPORT:noConsole`, mas sem
  `-SPORT:noConsole` ela abre a sua própria janela de console Swing. O projeto
  não publica nenhuma licença (verificado em 2026-11-02), por isso esta pasta não a
  usa. Em 2026-11-20, a página do projeto oferece uma versão mais nova que exige
  Java 25 ou posterior. Você pode saber mais em
  https://portablesimula.github.io/github.io/.
- **Por que um compilador C é necessário:** o Cim gera código C, que o compilador C
  transforma no programa. A saída do `build.sh` mostra o comando `gcc` que ele executa.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | `install.sh`, `build.sh`, `run.sh --verify` (instalação executada uma vez a partir de um prefixo novo) |
| macOS Apple Silicon | ⚠️ não verificado | as opções de compilação do `install.sh` foram testadas apenas no Intel |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | a mesma receita deve valer. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, a compilação do GNU Cim falhou com um erro do compilador. Instale as ferramentas de compilação com `sudo apt-get install build-essential`, compile o GNU Cim a partir do arquivo-fonte `cim-5.1.tar.gz` [5] e execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | não executado; os scripts têm como alvo o sh POSIX. Instale o WSL com `wsl --install` em um PowerShell de administrador [6], abra o shell do Ubuntu, siga os passos do Linux e execute `./run.sh` ali. |

## Saída esperada
`./run.sh` (depois de `./build.sh`) imprime uma linha e encerra com status 0:
```text
==> Run the program
    WHY: build/hello is the native program that build.sh made from hello.sim.
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. GNU Cim, project page. GNU Project. <https://www.gnu.org/software/cim/cim.html> (acessado em 2026-11-10; cópia arquivada: <https://web.archive.org/web/20261005162711/http://www.gnu.org/software/cim/cim.html>, acessada em 2026-11-22)
2. GNU Cim 5.1 source tarball and manual (`cim.info`). GNU Project. <https://ftp.gnu.org/gnu/cim/> (acessado em 2026-11-10)
3. Dahl, Ole-Johan, Myhrhaug, B. and Nygaard, K. *Simula 67 Common Base Language*. Norwegian Computing Center, report NR 743, 1968 (revised 1970, 1982, 1984). <https://www.softwarepreservation.org/projects/ALGOL/manual/NR_report_743_Dahl_Myhrhaug_Nygaard_Simula-67-Common-Base-Language.pdf> (acessado em 2026-11-10)
4. Portable Simula Revisited. <https://portablesimula.github.io/github.io/> (acessado em 2026-11-20)
5. Index of the Cim release folder. GNU Project. <https://ftp.gnu.org/gnu/cim/> (acessado em 2026-11-25)
6. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (acessado em 2026-11-25)
