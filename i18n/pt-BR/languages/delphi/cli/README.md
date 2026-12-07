---
source: languages/delphi/cli/README.md
source_sha: 65aa5b19a99bdcad725436f0b70f020bf2275b54
---
# Delphi · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Delphi](../README.md)

> 🔶 O código-fonte está no dialeto Delphi do Object Pascal, compilado pelo
> Free Pascal 3.2.2 (`{$mode delphi}`); o Embarcadero Delphi em si não é
> utilizado.

## O que é
Um programa de linha de comando, escrito no dialeto Delphi, que imprime uma
linha: `Hello, World!`. O Free Pascal o compila em um programa nativo
(`build/hello`).

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Free Pascal (`fpc`) | 3.2.2 (instalador oficial para macOS, SHA-256 verificado) | compila `hello.pas` no modo Delphi |
| Ferramentas de linha de comando da Apple | do macOS | o linker e o montador que o `fpc` chama |

## Início rápido
```sh
./install.sh   # check / install Free Pascal 3.2.2 (asks before installing)
./build.sh     # compile hello.pas to build/hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o `fpc`. Se estiver ausente, baixa o instalador oficial do Free Pascal 3.2.2 para macOS, confere seu digest SHA-256 e o descompacta em `~/.local/fpc-3.2.2` (sem sudo) | O Free Pascal é o compilador que substitui o Delphi |
| `build.sh` | Executa `fpc -Mdelphi -FEbuild -FUbuild -obuild/hello hello.pas` | `-Mdelphi` seleciona o dialeto Delphi, `-FE`/`-FU` mantêm a saída em `build/` |
| `run.sh` | Executa `build/hello`. `--verify` executa a mesma verificação e termina | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |
| `delphi-env.sh` | Define a versão, o digest, a pasta de instalação e o `PATH` (carregado com source, não executado) | compartilhado por `install.sh` e `build.sh` |

## Estrutura de pastas
```text
cli/
├── README.md        this file
├── install.sh       checks / installs Free Pascal 3.2.2
├── delphi-env.sh    version, SHA-256 digest, install folder (sourced)
├── build.sh         compiles hello.pas in Delphi mode
├── run.sh           runs build/hello
├── hello.pas        the program (Delphi dialect)
└── build/           generated files, ignored by git
```
Referência de estrutura: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).

## Passo a passo
1. **Comentários `(* ... *)`.** Os comentários do Pascal usam chaves `{ }` ou
   `(* *)`. Este arquivo usa `(* *)` porque seu texto contém `{$mode delphi}`,
   e um comentário com chaves terminaria antes do fim.
2. **`program hello;`** dá nome ao programa. O nome corresponde ao do arquivo.
3. **`{$mode delphi}`** é uma diretiva de compilador (começa com `{$`). Ela
   seleciona as regras do Delphi, por exemplo o comportamento de classes e de
   exceções do Delphi.
4. **`begin ... end.`** é o bloco principal. O `.` final encerra o programa.
5. **`WriteLn('Hello, World!');`** escreve o texto e uma quebra de linha. O
   texto usa aspas simples: no Delphi, uma string entre aspas duplas não é uma
   string Pascal.

Diferença em relação às outras linguagens do repositório: um programa é um
bloco `program` com `begin ... end.`, e não uma função chamada `main`.

## Por que esta toolchain
- **O Free Pascal** é um compilador gratuito para Pascal e Object Pascal, e
  seu modo Delphi aceita código no estilo Delphi [1][2].
- **O Delphi** (Embarcadero; edições pagas e uma Community Edition gratuita
  [3]) é o produto que dá nome ao dialeto. Ele não é verificado aqui, portanto
  não é utilizado [3].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | `install.sh` (Free Pascal já presente), `build.sh`, `run.sh --verify` |
| macOS Apple Silicon | ⚠️ não verificado | o mesmo instalador cobre os dois tipos de Mac (o nome do arquivo diz `intelarm64`); não executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `install.sh` usa `apt-get install fpc`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | o `install.sh` para e aponta para a página de download do Free Pascal; não executado. O Delphi em si não é verificado. Baixe o Free Pascal 3.2.2 para Windows em https://sourceforge.net/projects/freepascal/files/Win32/3.2.2/ (ver [2]) e, em seguida, execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
`./run.sh` (após `./build.sh`) imprime uma linha e termina com status 0:
```text
Hello, World!
```
A `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. Free Pascal User's Guide, compiler modes and command-line options (`-M`, `-FE`, `-FU`, `-o`). Free Pascal. <https://gitlab.com/freepascal.org/fpc/documentation/-/blob/main/tex/user.tex> (acessado em 2026-11-10)
2. Free Pascal home page (version 3.2.2). Free Pascal. <https://www.freepascal.org/> (acessado em 2026-11-10)
3. Embarcadero Delphi product page. Embarcadero Technologies. <https://www.embarcadero.com/products/delphi> (acessado em 2026-11-20)
