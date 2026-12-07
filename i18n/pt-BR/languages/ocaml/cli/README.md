---
source: languages/ocaml/cli/README.md
source_sha: e49b7725a715bf28e6ef93aa74064c66f332ff32
---
# OCaml · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [OCaml](../README.md)

## O que é
Um programa de linha de comando, escrito em OCaml, que imprime uma linha:
`Hello, World!`. O compilador `ocamlopt` transforma o `hello.ml` em um
executável nativo, o `build/hello`. O OCaml tem outros dois comandos de aparência semelhante. O
comando `ocaml` é o toplevel, um laço interativo que também pode executar um
script [1]. O comando `ocamlc` compila para bytecode, em vez de código nativo
[2]. Esta pasta usa o `ocamlopt` porque ele liga um executável nativo autônomo [2].

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| OCaml (`ocamlopt`) | 5.5.2 (fórmula `ocaml` do Homebrew, compilada a partir do código-fonte) | compila o `hello.ml` para um programa nativo |
| Compilador C (Apple clang) | das Command Line Tools | o `ocamlopt` o chama para montar e ligar |
| Homebrew | qualquer versão recente | instala o `ocaml` (somente se o `ocamlopt` não estiver instalado) |

O Homebrew verifica o SHA-256 do arquivo de código-fonte antes de compilar. Para a
versão 5.5.2, a fórmula lista
`5503e1baad8b625da35f1fe71d47558014fa36253ae5f1a22cc3a18fab041e0d` para
`ocaml-5.5.2.tar.xz` [3]. A fórmula não lista nenhuma bottle para macOS Intel; por isso,
`brew install ocaml` compila o OCaml na sua máquina [3].

## Início rápido
```sh
./install.sh   # check / install ocamlopt (asks before running brew install ocaml)
./build.sh     # compile hello.ml to build/hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `ocamlopt` está instalado e se é a versão 5.5.2. Se não estiver, oferece `brew install ocaml` | O OCaml precisa de um compilador. O `ocaml-env.sh` fixa a versão e encontra a pasta do Homebrew; assim, nenhuma configuração do shell é necessária |
| `build.sh` | Copia o `hello.ml` para `build/` e executa ali `ocamlopt -o hello hello.ml` | O `ocamlopt` grava `hello.cmi`, `hello.cmx` e `hello.o` ao lado do arquivo-fonte; a cópia mantém limpa a pasta do código-fonte |
| `run.sh` | Executa `build/hello`. O `--verify` executa a mesma verificação e termina por conta própria | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks / installs ocamlopt (Homebrew formula ocaml)
├── ocaml-env.sh   pinned version, source SHA-256, Homebrew path (sourced)
├── build.sh       compiles hello.ml (in build/)
├── run.sh         runs build/hello
├── hello.ml       the program (one phrase)
└── build/         generated files, ignored by git
```
Referência de layout: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
Um arquivo-fonte com a extensão `.ml` é um arquivo de implementação do OCaml [2].

## Passo a passo
1. **Comentários** começam com os dois caracteres `(` e `*` e terminam com `*` e
   `)`. Eles podem ser aninhados [8].
2. **`let () = ...`** é uma frase (phrase). Um arquivo `.ml` é uma sequência de frases que
   o OCaml avalia em ordem; por isso, o programa não precisa de uma função `main` [4]. O
   lado esquerdo, `()`, é o valor do tipo `unit`, o tipo de uma expressão que
   não retorna nenhum resultado útil: o manual mostra `- : unit = ()` como o resultado de
   uma chamada assim [4].
3. **`print_endline "Hello, World!"`** chama uma função da biblioteca
   padrão, que o OCaml abre para todo programa. Sua documentação diz: "Print
   a string, followed by a newline character, on standard output and flush
   standard output" [5] (tradução livre: "Imprime uma string, seguida de um caractere de quebra de linha, na saída padrão e descarrega a saída padrão"). É por isso que o `hello.ml` usa `print_endline`:
   `print_string` imprime uma string sem quebra de linha [5]; assim, a saída ficaria sem
   a quebra de linha final.
4. **Sem ponto e vírgula, sem chaves, sem `main`.** Compare com [C](../../c/README.md) e
   [Java](../../java/README.md).

A diferença entre os três comandos:

| Comando | O que faz | Fonte |
|---|---|---|
| `ocaml` | toplevel: lê frases, avalia-as e imprime o resultado; também pode executar um arquivo de script | [1] |
| `ocamlc` | compilador em lote para bytecode | [2] |
| `ocamlopt` | compilador em lote para código nativo, mais rápido na execução e mais lento na compilação | [2] |

## Por que esta toolchain
- O `ocamlopt` é o compilador de código nativo do OCaml. Ele faz parte da distribuição do
  OCaml [2]. Sua saída é um executável; por isso, os scripts seguem o mesmo
  padrão `build.sh`, `run.sh` das demais linguagens compiladas.
- A fórmula `ocaml` do Homebrew empacota a versão 5.5.2 (licença LGPL-2.1-only
  com a exceção de ligação do OCaml) [3]. O projeto OCaml lista a 5.5.2 como lançada em
  2026-10-23 [6].
- O OCaml.org descreve outras formas de instalar o OCaml [7]. Esta pasta usa o Homebrew
  porque o Homebrew verifica o SHA-256 do arquivo de código-fonte [3].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-11) | OCaml 5.5.2 da fórmula do Homebrew; `install.sh`, `build.sh`, `run.sh` e `run.sh --verify` executam a partir de um shell limpo (`env -i`) |
| macOS Apple Silicon | ⚠️ não verificado | O Homebrew lista uma bottle para Apple Silicon [3]; os scripts não foram executados ali |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | os scripts usam o Homebrew no Linux. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` precisa do Homebrew, que o Ubuntu não tem. Para instalar o OCaml manualmente, execute `sudo apt-get install opam` e depois `opam init` [9]; em seguida, execute `./build.sh` e `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou o `ocamlopt` e parou; ele instala o OCaml apenas com o Homebrew. Para instalar o OCaml, execute `winget install Git.Git OCaml.opam` [9] (veja também a página de instalação do OCaml [7]). Em seguida, execute `./build.sh` e `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
Execute estes comandos nesta pasta:
```sh
./build.sh
./run.sh
```
`./run.sh` imprime uma linha depois de suas mensagens de etapa e termina com código de saída 0:
```text
==> Run the program
    WHY: build/hello is the native program that build.sh made from hello.ml.
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. The toplevel system or REPL (`ocaml`), chapter 14 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/toplevel.html> (acessado em 2026-11-11)
2. Native-code compilation (ocamlopt), chapter 16 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/native.html> (acessado em 2026-11-11)
3. Homebrew formula `ocaml` (version 5.5.2, source SHA-256, bottles). Homebrew. <https://formulae.brew.sh/formula/ocaml> (acessado em 2026-11-11)
4. The core language, chapter 1 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/coreexamples.html> (acessado em 2026-11-11)
5. The OCaml library, module `Stdlib`, release 5.5. Inria. <https://ocaml.org/manual/5.5/api/Stdlib.html> (acessado em 2026-11-11)
6. OCaml 5.5.2 release notes. OCaml.org. <https://ocaml.org/releases/5.5.2> (acessado em 2026-11-11)
7. Install OCaml. OCaml.org. <https://ocaml.org/install> (acessado em 2026-11-11)
8. Lexical conventions, chapter 11 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/lex.html> (acessado em 2026-11-11)
9. Installing OCaml. OCaml.org. <https://ocaml.org/docs/installing-ocaml> (acessado em 2026-11-25)
