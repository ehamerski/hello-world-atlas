---
source: languages/bash/cli/README.md
source_sha: 45ca7e0a497f2f188e7f0ffe00b1fdb59e3d6496
---
# Bash · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Bash](../README.md)

## O que é
Um programa de linha de comando, escrito em Bash, que imprime uma linha:
`Hello, World!`. O Bash é um interpretador: o programa `bash` lê o `hello.sh`
e executa seus comandos de cima para baixo [1]. Não há etapa de compilação,
então esta pasta não tem `build.sh`.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Bash | 5.3.20 (fórmula `bash` do Homebrew) | executa o `hello.sh` |
| Homebrew | qualquer versão recente | instala a fórmula `bash`, apenas se você quiser (opcional) |

O programa também roda no Bash do sistema, em `/bin/bash`, que é a versão
3.2.57 no Mac de desenvolvimento (saída de `/bin/bash --version`, 2026-11-12).
Portanto, a instalação pelo Homebrew é opcional. A página da fórmula lista a
versão 5.3.20, a licença GPL-3.0-or-later e bottles (pacotes pré-compilados)
apenas para Apple Silicon e Linux, então no macOS Intel o `brew install bash`
compila a partir do código-fonte [2].

## Início rápido
```sh
./install.sh   # check Bash (offers brew install bash if Homebrew is present and Bash is missing from it)
./run.sh       # run it
```
Não há `build.sh`: o Bash interpreta o script.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `bash` está no seu PATH e imprime sua versão e a versão de `/bin/bash`. Se o Homebrew estiver presente mas o `bash` dele não, oferece `brew install bash` e só o executa se você responder `y` | O `hello.sh` precisa de um Bash para executá-lo. A etapa do Homebrew é opcional, e não se usa `sudo` |
| `run.sh` | Executa `bash hello.sh` (`--verify` executa uma autoverificação e termina) | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine; um programa cli não precisa de verificação extra |
| `hello.sh` | O programa: um único comando `printf` | O arquivo de código-fonte que o interpretador lê |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks Bash (optional Homebrew install)
├── run.sh         runs hello.sh
└── hello.sh       the program (one command)
```
Referência de organização: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
Um script de shell é um arquivo de texto com comandos de shell [1].

## Passo a passo
1. **`#!/usr/bin/env bash`** é a linha shebang. Se um script é executado como
   programa (`./hello.sh`) e tem o bit de execução ativado, o Bash o executa
   como se você tivesse digitado `bash hello.sh` [1]. O `env` encontra o
   primeiro `bash` no seu PATH.
2. Os **comentários** começam com `#`: o shell ignora o `#` e o resto da
   linha [3].
3. **`printf 'Hello, World!\n'`** executa o builtin `printf`, um comando que
   faz parte do shell e não precisa de importação [4]. O primeiro argumento é
   o formato: os caracteres comuns são copiados para a saída e a sequência de
   escape `\n` vira uma quebra de linha [4]. O `printf` não acrescenta
   quebra de linha por conta própria, então o formato termina com `\n`.
4. As **aspas simples** preservam o valor literal de cada caractere dentro
   delas, então o shell não mexe no texto [5].
5. **Por que `printf` e não `echo`:** o POSIX diz "New applications are
   encouraged to use printf instead of echo" [6] (tradução livre: "Recomenda-se
   que novas aplicações usem printf em vez de echo").
6. **Sem `main`, sem ponto e vírgula, sem importação.** Compare com [C](../../c/README.md) e
   [OCaml](../../ocaml/README.md), ou veja as [comparações](../../../docs/comparisons.md).

## Por que esta toolchain
- O Bash é o shell do Projeto GNU e é em grande parte compatível com o `sh` [1].
  A página do GNU afirma que ele é software livre sob a GNU GPL, versão 3 ou
  posterior [7].
- A fórmula `bash` do Homebrew empacota a 5.3.20 [2]. A página inicial do Bash
  diz que o Bash é mantido por Chet Ramey [7].
- Este programa usa apenas `printf`, então roda igual no Bash 3.2.57 e no
  5.3.20 (as duas execuções abaixo).

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-12) | Bash 5.3.20 do Homebrew; `install.sh`, `run.sh` e `run.sh --verify` terminam com 0; `/bin/bash hello.sh` (3.2.57) imprime a mesma linha |
| macOS Apple Silicon | ⚠️ não verificado | o Homebrew lista um bottle lá [2]; os scripts não foram executados lá |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. O Bash já acompanha o Debian e o Ubuntu, portanto nada precisa ser instalado; a página do GNU Bash [7] lista downloads para outros sistemas. |
| Windows (Git Bash / WSL) | ✅ verificado no CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25; passou. O Git Bash, que acompanha o Git for Windows [8], fornece o Bash. O WSL não foi verificado; ele se comporta como o Linux. |

## Saída esperada
O `./run.sh` imprime uma linha depois de suas mensagens de etapa e termina com status 0:
```text
==> Run the program
    WHY: 'bash hello.sh' starts the interpreter, which runs the file from top to bottom.
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. Bash Reference Manual: 1.1 What is Bash?, 3.8 Shell Scripts. GNU Project. <https://www.gnu.org/software/bash/manual/bash.html> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261117122406/https://www.gnu.org/software/bash/manual/bash.html>, acessada em 2026-11-22)
2. Homebrew formula `bash` (version 5.3.20, license GPL-3.0-or-later, bottles). Homebrew. <https://formulae.brew.sh/formula/bash> (acessado em 2026-11-12)
3. Bash Reference Manual: 3.1 Shell Syntax (comments). GNU Project. <https://www.gnu.org/software/bash/manual/bash.html> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261117122406/https://www.gnu.org/software/bash/manual/bash.html>, acessada em 2026-11-22)
4. Bash Reference Manual: 4.2 Bash Builtin Commands, `printf`. GNU Project. <https://www.gnu.org/software/bash/manual/bash.html> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261117122406/https://www.gnu.org/software/bash/manual/bash.html>, acessada em 2026-11-22)
5. Bash Reference Manual: 3.1.2.2 Single Quotes. GNU Project. <https://www.gnu.org/software/bash/manual/bash.html> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261117122406/https://www.gnu.org/software/bash/manual/bash.html>, acessada em 2026-11-22)
6. echo, application usage. The Open Group Base Specifications Issue 8, IEEE Std 1003.1-2024. <https://pubs.opengroup.org/onlinepubs/9799919799/utilities/echo.html> (acessado em 2026-11-12)
7. Bash home page. GNU Project. <https://www.gnu.org/software/bash/> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261104064618/http://www.gnu.org/software/bash/>, acessada em 2026-11-22)
8. Git for Windows. Git for Windows project. <https://gitforwindows.org/> (acessado em 2026-11-25)
