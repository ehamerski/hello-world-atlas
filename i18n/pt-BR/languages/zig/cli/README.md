---
source: languages/zig/cli/README.md
source_sha: 7c01dd8766b29b9c792149bd2fcc012fe84ebc50
---
# Zig · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Zig](../README.md)

## O que é
Um programa de linha de comando, escrito em Zig, que imprime uma linha:
`Hello, World!`. O comando de compilador `zig build-exe` transforma `hello.zig`
em um executável nativo, `build/hello` [1][2]. O programa escreve na saída
padrão (stdout), de modo que um pipe como `./run.sh | cat` recebe a linha.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Zig | 0.17.0 (tarball oficial de ziglang.org) | compila `hello.zig` em um programa nativo; o tarball também contém a biblioteca padrão |
| `curl`, `shasum`, `tar` | do macOS | o `install.sh` baixa o tarball, verifica seu digest SHA-256 e o descompacta (somente se o Zig não estiver instalado) |

O projeto Zig publica a URL e o digest SHA-256 de cada tarball em seu
índice de downloads. Para `0.17.0` / `x86_64-macos`, o índice lista
`4f9a1c5269aa17ebda5e6d3c2b89d6cbf36f7d2b22a0306e9ab98f25f95529c6` [3].
O `zig-env.sh` fixa o mesmo digest, e o `install.sh` verifica o download
contra ele. A página de download também lista uma assinatura minisign para cada arquivo [4];
esta pasta verifica apenas o digest SHA-256.

## Início rápido
```sh
./install.sh   # check / install Zig 0.17.0 (asks before downloading)
./build.sh     # compile hello.zig to build/hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se `zig` está em `~/.local/zig-x86_64-macos-0.17.0`. Se não estiver, pergunta, baixa o tarball, verifica seu digest SHA-256 e o descompacta ali. Nunca usa `sudo` | o programa não pode ser compilado sem o compilador; uma pasta no seu diretório pessoal não exige direitos de administrador |
| `zig-env.sh` | Carregado (sourced) pelos outros scripts: versão, URL, digest, pasta de instalação, `PATH` | os três scripts passam a encontrar o mesmo compilador, seja qual for o `PATH` do seu shell |
| `build.sh` | Executa `zig build-exe hello.zig -femit-bin=build/hello --cache-dir build/cache` | `-femit-bin` nomeia o arquivo de saída e `--cache-dir` mantém o cache do compilador em `build/` [2] |
| `run.sh` | Executa `build/hello`. `--verify` executa a mesma verificação e termina por conta própria | o `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks / installs Zig from the official tarball
├── zig-env.sh     pinned version, URL, SHA-256, install folder (sourced)
├── build.sh       compiles hello.zig
├── run.sh         runs build/hello
├── hello.zig      the program
└── build/         generated files, ignored by git
```
Referência de layout: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
Um único arquivo Zig é compilado com `zig build-exe hello.zig` [1]. Projetos Zig
maiores usam `build.zig`; este programa não precisa dele.

## Passo a passo
1. **`const std = @import("std");`** `@import` é uma função embutida:
   as funções embutidas começam com `@` e são fornecidas pelo compilador [1].
   `"std"` nomeia a biblioteca padrão. `const` associa um nome que não
   muda; a referência da linguagem prefere `const` a `var` [1].
2. **`pub fn main(init: std.process.Init) !void`** é o ponto de entrada. `pub`
   torna a função visível fora do arquivo. No Zig 0.17.0, o código de inicialização
   passa `init`, um valor cujos campos incluem `io`, `gpa`, `arena` e
   `environ_map` [5]. O `!` em `!void` marca uma união de erro: `main` não retorna
   nada ou retorna um erro [1]. Compare com [C](../../c/README.md), em que `main`
   não recebe esse argumento.
3. **`std.Io.File.stdout()`** é o arquivo da saída padrão. **`writeStreamingAll`**
   escreve todos os bytes do texto; ele recebe `init.io` como segundo argumento [1][5].
   O Zig obriga o programa a passar o valor `Io` a qualquer código que faça entrada ou saída.
4. **`"Hello, World!\n"`** termina com `\n`, o caractere de nova linha. Esta chamada não
   acrescenta nenhum.
5. **`try`** retorna o erro de `main` quando a escrita falha.
6. **`std.debug.print`** é a outra forma de imprimir na referência da linguagem,
   e escreve no erro padrão (stderr), não no stdout [1]. Este programa não
   a usa.
7. **Compare** as outras linguagens em [comparações](../../../docs/comparisons.md).

## Por que esta toolchain
- `zig build-exe` é o comando de compilador da distribuição do Zig. A referência
  da linguagem compila seu Hello World com `zig build-exe hello.zig` [1].
- O tarball não precisa de instalador: ele contém o programa `zig` e sua biblioteca
  padrão [3][4]. Esta é a distribuição do próprio projeto Zig, portanto o `install.sh`
  não precisa de gerenciador de pacotes.
- O Zig 0.17.0 é datado de 2026-10-01 no índice de downloads, e o 0.17.1 é datado de
  2026-11-02 [3]. Esta pasta fixa o 0.17.0, a versão com cuja documentação
  o código-fonte foi conferido.
- O modo de otimização padrão de `zig build-exe` é Debug: sua ajuda lista
  `-O` com "debug (default)" [2].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-12) | Zig 0.17.0 do tarball oficial; `install.sh`, `build.sh`, `run.sh` e `run.sh --verify` |
| macOS Apple Silicon | ⚠️ não verificado | o tarball fixado é para Intel; o índice de downloads lista outros tarballs [3]; os scripts não foram executados ali |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | o mesmo: o `install.sh` para com uma mensagem. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` não tem um caminho para Linux. Baixe o `tar.xz` x86_64 para Linux na página de download [4] e execute `./build.sh` e `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` baixa o Zig apenas para macOS e Linux e para no Windows. Veja a página de download [4] ou use a via nativa `winget install -e --id zig.zig` [6]. Em seguida, execute `./build.sh` e `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
Execute estes comandos nesta pasta:
```sh
./build.sh
./run.sh
```
O `./run.sh` imprime uma linha após suas mensagens de etapa e termina com status 0:
```text
==> Run the program
    WHY: build/hello is the native program that build.sh made from hello.zig.
Hello, World!
```
A `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. Zig Language Reference 0.17.0. Zig Software Foundation. <https://ziglang.org/documentation/0.17.0/> (acessado em 2026-11-12)
2. `zig build-exe --help`, Zig 0.17.0 (opções `-femit-bin`, `--cache-dir`, `-O`). Zig Software Foundation. Saída do compilador instalado (executado em 2026-11-12)
3. Zig download index (JSON): tarballs, SHA-256 digests, dates. Zig Software Foundation. <https://ziglang.org/download/index.json> (acessado em 2026-11-12)
4. Download & Documentation. Zig Software Foundation. <https://ziglang.org/download/> (acessado em 2026-11-12)
5. Zig standard library 0.17.0 (`std.process.Init`, `std.Io.File.writeStreamingAll`). Zig Software Foundation. <https://ziglang.org/documentation/0.17.0/std/> (acessado em 2026-11-12)
6. Getting Started. Zig Software Foundation. <https://ziglang.org/learn/getting-started/> (acessado em 2026-11-25)
