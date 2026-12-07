---
source: languages/objectivec/cli/README.md
source_sha: 5a4500a4baf8e227fa300b4a23443ac7868fda7b
---
# Objective-C · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Objective-C](../README.md)

## O que é
Um programa de linha de comando que imprime `Hello, World!` na saída padrão.
O código-fonte é um único arquivo Objective-C compilado com o `clang` até
virar um executável nativo.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Clang | 21.0.0 (Apple clang) | Compila o código-fonte Objective-C para código nativo |
| Framework Foundation | sistema macOS | Fornece NSString e as classes centrais do Objective-C |

## Início rápido
```sh
./install.sh   # check the toolchain
./build.sh     # compile hello.m → hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `clang` com suporte a Objective-C está disponível | O Clang acompanha as Xcode Command Line Tools no macOS |
| `build.sh` | Executa `clang hello.m -o hello -framework Foundation` | O Objective-C é compilado; o código-fonte precisa virar um executável nativo |
| `run.sh` | Executa `./hello` (compila antes, se necessário) | O executável é vinculado ao Foundation em tempo de execução |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks the Clang toolchain
├── build.sh       compiles hello.m
├── run.sh         runs the program
└── hello.m        the source code
```
Referência de organização: [Clang user manual](https://clang.llvm.org/docs/UsersManual.html)

## Passo a passo

1. **`#import <Foundation/Foundation.h>`** — importa o cabeçalho do framework
   Foundation. É o equivalente em Objective-C do `#include` do C. A diretiva
   `#import` (em vez de `#include`) evita automaticamente a inclusão dupla. O
   Foundation fornece `NSString`, `NSArray`, `NSDictionary` e outras classes
   centrais. Compare com o `import java.lang.String` do Java ou o
   `import Foundation` do Swift.

2. **`int main(int argc, const char * argv[])`** — o ponto de entrada do
   programa, idêntico ao `main()` do C. O Objective-C é um superconjunto do C,
   portanto todas as construções do C são válidas. Os parâmetros `argc` e
   `argv` carregam os argumentos de linha de comando. Compare com o
   `func main()` do Go ou o `if __name__ == "__main__"` do Python.

3. **`@autoreleasepool { ... }`** — cria um autorelease pool. No Objective-C
   com ARC (Automatic Reference Counting), os objetos são retidos e liberados
   automaticamente. Os objetos com liberação automática são adicionados ao
   pool atual e liberados quando o pool é esvaziado. Em um programa de linha
   de comando, é preciso criar o pool manualmente (ao contrário das
   aplicações GUI, em que o framework o cria). Compare com o RAII do C++ ou os
   escopos do Rust.

4. **`[NSString stringWithFormat:@"Hello, World!"]`** — cria uma NSString com o
   método de classe `stringWithFormat:`. A sintaxe de colchetes é o mecanismo
   de envio de mensagens do Objective-C: `[receiver message:argument]`. É
   equivalente ao `String(format: "Hello, World!")` do Swift ou ao
   `String.format("Hello, World!")` do Java.

5. **`[... UTF8String]`** — converte a NSString em um `const char *` do C
   codificado em UTF-8. Isso permite passar a string ao `printf()` do C.
   Compare com o `String.utf8` do Swift ou o
   `String.getBytes(StandardCharsets.UTF_8)` do Java.

6. **`printf("%s\n", ...)`** — imprime a string com a E/S padrão do C. O
   programa usa `printf` em vez de `NSLog` porque o `NSLog` adiciona um
   carimbo de data e hora e escreve na saída de erro (stderr), não na saída
   padrão (stdout). Compare com o `puts()` do C ou o `print()` do Python.

## Por que esta toolchain
O Clang (parte do projeto LLVM) é o compilador padrão de C, C++ e Objective-C
no macOS. A Apple o adotou como compilador padrão no Xcode 4.1 (2011). O Clang
produz executáveis Mach-O no macOS e ELF no Linux. O framework Foundation
fornece as classes centrais do Objective-C e vem pré-instalado no macOS. No
Linux, o GNUstep fornece uma implementação compatível do Foundation, mas ela
não é verificada nesta máquina.

Fontes: [Clang user manual](https://clang.llvm.org/docs/UsersManual.html),
[Foundation framework](https://developer.apple.com/documentation/foundation),
[GNUstep](https://www.gnustep.org/)

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-06) | Clang 21.0.0 pelas Xcode CLI tools |
| macOS Apple Silicon | ⚠️ não verificado | Mesmos comandos; o Clang é nativo no Apple Silicon |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | Requer o GNUstep para o Foundation; `sudo apt install gnustep-devel`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, nenhum `clang` foi instalado. Instale manualmente com `sudo apt-get install gnustep-devel` [5] e execute `./build.sh` e `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | Executar pelo WSL com o GNUstep. Instale o WSL com `wsl --install` em um PowerShell de administrador [6], abra o shell do Ubuntu, siga os passos do Linux e execute `./build.sh` e `./run.sh` ali. |

## Saída esperada
```text
Hello, World!
```

## Fontes
1. Clang user manual. LLVM.org. [clang.llvm.org/docs/UsersManual.html](https://clang.llvm.org/docs/UsersManual.html) (acessado em 2026-11-06)
2. Foundation framework. Apple Inc. [developer.apple.com/documentation/foundation](https://developer.apple.com/documentation/foundation) (acessado em 2026-11-06)
3. Objective-C Programming Language. Apple Inc. [developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) (acessado em 2026-11-06)
4. GNUstep — Open-source Cocoa. [GNUstep](https://www.gnustep.org/) (acessado em 2026-11-06)
5. Package `gnustep-devel` (trixie). Debian. <https://packages.debian.org/stable/gnustep-devel> (acessado em 2026-11-25)
6. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (acessado em 2026-11-25)
