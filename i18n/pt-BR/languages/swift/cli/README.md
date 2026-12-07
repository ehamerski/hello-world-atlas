---
source: languages/swift/cli/README.md
source_sha: 517a01eb5b6114379699d5662aa071c931b967b7
---
# Swift · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Swift](../README.md)

## O que é
Um programa de linha de comando que imprime `Hello, World!` na saída padrão.
O código-fonte é um único arquivo Swift, compilado com `swiftc` em um
executável nativo.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Swift (swiftc) | 6.3.2 | compila o código-fonte Swift em código nativo |

## Início rápido
```sh
./install.sh   # check the toolchain
./build.sh     # compile hello.swift → hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `swiftc` (Swift 5 ou posterior) está disponível e oferece instalá-lo | o Swift vem pré-instalado no macOS com o Xcode; no Linux, precisa ser instalado separadamente |
| `build.sh` | Executa `swiftc hello.swift -o hello` | o Swift é compilado; o código-fonte precisa virar um executável nativo antes de rodar |
| `run.sh` | Executa `./hello` (compila antes, se necessário); `--verify` confere a saída | a opção `--verify` confirma que o programa imprime o texto esperado |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks the Swift toolchain
├── build.sh       compiles hello.swift
├── run.sh         runs the program
└── hello.swift    the source code
```
Referência de organização: [Swift compiler driver](https://github.com/swiftlang/swift/blob/main/docs/Driver.md)

## Passo a passo

1. **`print("Hello, World!")`** — o programa inteiro. O código no escopo
   global é o ponto de entrada, portanto não há função `main()`. `print` faz
   parte da biblioteca padrão do Swift (o módulo chamado `Swift`), que todo
   arquivo Swift importa automaticamente; por isso, o arquivo não tem linha
   `import`. Seu parâmetro é `Any...`: ele aceita qualquer quantidade de
   valores de qualquer tipo e escreve seu texto, seguido de uma quebra de
   linha. O literal de string `"Hello, World!"` é inferido como `String`.
   Compare com o `printf()` do C, que precisa de `#include <stdio.h>`, ou com
   o `System.out.println()` do Java.

2. **`swiftc hello.swift -o hello`** (em `build.sh`) — compila o arquivo em
   um executável nativo. No macOS, ele é ligado dinamicamente a
   `/usr/lib/swift/libswiftCore.dylib`, a biblioteca padrão do Swift que
   acompanha o macOS desde o Swift 5. Execute `otool -L hello` para vê-la.

## Por que esta toolchain
O `swiftc` é o compilador oficial do Swift, parte do projeto de código aberto
Swift. Ele produz executáveis nativos otimizados para a plataforma de
destino. Desde o Swift 5, a ABI é estável nas plataformas Apple; por isso, as
bibliotecas do Swift acompanham cada versão do macOS em vez de serem copiadas
para cada programa.

Fonte: [Swift 5 Released!](https://www.swift.org/blog/swift-5-released/)

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-19) | Swift 6.3.2 pelas ferramentas de linha de comando do Xcode |
| macOS Apple Silicon | ⚠️ não verificado | O Swift é nativo no Apple Silicon; os mesmos comandos se aplicam |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | Instalar o Swift a partir de swift.org; o runtime do Swift precisa estar disponível em tempo de execução. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` apenas imprime os passos de instalação e não instala o Swift. No Ubuntu, instale o Swiftly com `curl -O https://download.swift.org/swiftly/linux/swiftly-$(uname -m).tar.gz`, `tar zxf swiftly-$(uname -m).tar.gz` e `./swiftly init` [4]. Em seguida, execute `./build.sh` e `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou o `swiftc` e parou. Executar pelo WSL (Swift para Linux) ou pelo MSYS2. Via nativa: `winget install --id Swift.Toolchain -e --source winget` [6], depois dos componentes do Visual Studio listados ali. Em seguida, execute `./build.sh` e `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
```text
Hello, World!
```

## Fontes
1. The Swift Programming Language (Swift 6), "A Swift Tour". Apple Inc. [docs.swift.org/latest/documentation/the-swift-programming-language/guidedtour](https://docs.swift.org/latest/documentation/the-swift-programming-language/guidedtour/) (acessado em 2026-11-19)
2. Swift compiler driver. Swift project. [github.com/swiftlang/swift](https://github.com/swiftlang/swift/blob/main/docs/Driver.md) (acessado em 2026-11-17)
3. Swift 5 Released! Ted Kremenek, Swift.org, 2019-03-25. [swift.org/blog](https://www.swift.org/blog/swift-5-released/) (acessado em 2026-11-17)
4. Swift on Linux. Swift.org. [swift.org/install/linux](https://www.swift.org/install/linux/) (acessado em 2026-11-06)
5. print(_:separator:terminator:). Apple Inc. [developer.apple.com/documentation/swift](https://developer.apple.com/documentation/swift/print(_:separator:terminator%3A%29) (acessado em 2026-11-19)
6. Install Swift on Windows. Swift.org. [swift.org/install/windows](https://www.swift.org/install/windows/) (acessado em 2026-11-25)
