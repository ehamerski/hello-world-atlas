---
source: languages/swift/desktop/README.md
source_sha: 5bd37e7c567e628acc2c9f146171bc84113eeaf1
---
# Swift · desktop: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Swift](../README.md)

## O que é
Uma aplicação desktop para macOS que abre uma janela com "Hello, World!" em
texto de título grande. Foi construída com o SwiftUI, o framework declarativo
de interface da Apple.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Swift (swiftc) | 6.3.2 | compila o código-fonte Swift com o SwiftUI |
| macOS SDK | 26 (Tahoe) | fornece os frameworks AppKit e SwiftUI |

## Início rápido
```sh
./install.sh   # check the toolchain
./build.sh     # compile hello.swift → hello
./run.sh       # open the window
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o sistema é macOS e se o `swiftc` (Swift 5 ou posterior) está disponível; oferece instalar as Command Line Tools | o SwiftUI exige os SDKs das plataformas Apple; ele não executa no Linux nem no Windows |
| `build.sh` | Executa `swiftc -parse-as-library hello.swift -o hello` | compila a aplicação SwiftUI em um executável Mach-O ligado ao AppKit e ao SwiftUI |
| `run.sh` | Executa `./hello`, que abre a janela até o leitor encerrar a aplicação. `--verify` o executa com `TF_VERIFY=1`: a aplicação imprime `Hello, World!` e fecha após cerca de 2 segundos | a autoverificação confirma a saída sem que uma pessoa precise fechar a janela |

## Estrutura de pastas
```text
desktop/
├── README.md      this file
├── install.sh     checks the Swift toolchain and macOS
├── build.sh       compiles hello.swift
├── run.sh         runs the program
├── screenshot.png the window, for "Expected output" below
└── hello.swift    the SwiftUI source code
```
Referência de organização: [SwiftUI App protocol](https://developer.apple.com/documentation/swiftui/app)

## Passo a passo

1. **`import SwiftUI`** — importa o framework SwiftUI. Isso dá acesso a
   `View`, `App`, `Text`, `WindowGroup` e a todas as primitivas do SwiftUI.
   Compare com o `import javafx.application.Application` do Java ou com o
   `import tkinter` do Python.
   `import AppKit` dá acesso a `NSApplication`, que a autoverificação
   (passo 6) usa para encerrar a aplicação.

2. **`@main struct HelloWorldApp: App`** — o atributo `@main` marca esta
   struct como o ponto de entrada da aplicação. O compilador gera a `main()`,
   que cria uma `NSApplication` e hospeda o conteúdo SwiftUI. O protocolo
   `App` exige uma propriedade `body` que retorne `some Scene`. Compare com o
   `static void Main()` do C# ou com o `func main()` do Go.

3. **`WindowGroup { ContentView() }`** — declara uma janela que contém a
   `ContentView`. O `WindowGroup` gerencia o ciclo de vida da janela
   (abertura, fechamento, várias instâncias). Compare com o `Stage` do JavaFX
   ou com o `QMainWindow` do Qt em C++.

4. **`struct ContentView: View`** — uma view do SwiftUI é uma struct que
   está em conformidade com o protocolo `View`. Sua propriedade `body`
   descreve a hierarquia da interface em uma sintaxe declarativa. Compare com
   o JSX do React ou com os templates do Vue.

5. **`Text("Hello, World!")`** — cria uma view de texto que exibe a string.
   `.font(.largeTitle)` aplica uma fonte do sistema no tamanho de título
   grande. `.frame(width:300, height:200)` define as dimensões da view.

6. **`ProcessInfo.processInfo.environment["TF_VERIFY"]`** — uma
   autoverificação: `./run.sh --verify` inicia a aplicação com
   `TF_VERIFY=1`. A aplicação imprime `Hello, World!` na saída padrão, abre a
   janela e encerra após cerca de 2 segundos com
   `NSApplication.shared.terminate(nil)`. Isso permite que um script confira
   a saída sem que uma pessoa feche a janela.

## Por que esta toolchain
O SwiftUI é o framework moderno de interface da Apple, apresentado na WWDC de
2019. Ele usa uma sintaxe declarativa semelhante à do React ou do Jetpack
Compose, na qual o leitor descreve como a interface deve ser e o framework
cuida da renderização. O SwiftUI executa em todas as plataformas Apple (iOS,
macOS, watchOS, tvOS) com uma API compartilhada.

Fonte: [SwiftUI — developer.apple.com](https://developer.apple.com/xcode/swiftui/)

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-19) | Swift 6.3.2, SwiftUI pelas ferramentas de linha de comando do Xcode |
| macOS Apple Silicon | ⚠️ não verificado | Mesmos comandos; o SwiftUI é nativo no Apple Silicon |
| Linux (Debian/Ubuntu) | ❌ não disponível | o SwiftUI exige os SDKs das plataformas Apple |
| Windows (Git Bash / WSL) | ❌ não disponível | o SwiftUI exige os SDKs das plataformas Apple |

## Saída esperada
Uma janela do macOS com o título "hello" (o nome do executável) que exibe
"Hello, World!" em texto de título grande. A view de texto mede 300×200
pontos; a janela ao redor dela pode ser maior.

![A janela com o título "hello" exibindo o texto "Hello, World!"](screenshot.png)

(Captura feita em 2026-11-19 no macOS Intel com `screencapture -x -o -l <window-id> screenshot.png`,
que captura apenas essa janela. Exige a permissão Gravação do Áudio do Sistema e da Tela (Screen & System Audio Recording)
em Ajustes do Sistema (System Settings) → Privacidade e Segurança (Privacy & Security). A janela fica cinza
na parte superior porque não é a janela ativa no momento da captura.)

## Fontes
1. SwiftUI documentation. Apple Inc. [developer.apple.com/xcode/swiftui](https://developer.apple.com/xcode/swiftui/) (acessado em 2026-11-06)
2. The Swift Programming Language (Swift 6). Apple Inc. [docs.swift.org/latest/documentation/the-swift-programming-language](https://docs.swift.org/latest/documentation/the-swift-programming-language/) (acessado em 2026-11-06)
3. @main attribute. Swift documentation. [docs.swift.org/latest/documentation/the-swift-programming-language/attributes](https://docs.swift.org/latest/documentation/the-swift-programming-language/attributes/) (acessado em 2026-11-06)
