---
source: languages/swift/mobile-ios/README.md
source_sha: ffc62feac51ced4cba3514f2d0f92a142acd719d
---
# Swift · mobile-ios: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Swift](../README.md)

## O que é
Um app para iPhone que mostra "Hello, World!" em texto grande na tela do
Simulator. Foi construído com o SwiftUI, o framework declarativo de interface
da Apple, o mesmo da versão [../desktop](../desktop/). O app executa no iOS
Simulator, que faz parte do Xcode, e não em um telefone real.

**Situação da verificação.** No Mac do mantenedor (macOS 26, Intel, Xcode
26.5, runtime do iOS Simulator 26.5 instalado), `install.sh`, `build.sh` e
`run.sh --verify` passam, e a captura de tela abaixo vem dessa execução. Os
mesmos passos também passam em um runner macOS Apple Silicon do GitHub
Actions por meio de [`.github/workflows/ios.yml`](../../../.github/workflows/ios.yml).

**O que o estudante precisa.** Um Mac com um Xcode atual, da Mac App Store
ou de [developer.apple.com/xcode](https://developer.apple.com/xcode/). As
Command Line Tools sozinhas não incluem o SDK do iOS nem o Simulator.

## Pré-requisitos
| Ferramenta | Versão utilizada (runner de CI) | Por que é necessária |
|---|---|---|
| Xcode (aplicativo completo) | o padrão da imagem `macos-26`; o job imprime a versão | Fornece o `xcodebuild`, o SDK do iOS e o Simulator |
| runtime do iOS Simulator | o que a imagem fornece; o `install.sh` verifica sua presença | Executa o app como um iPhone o executaria |
| Swift (`swiftc`) | o que acompanha esse Xcode | Compila o `hello.swift` |

## Início rápido
```sh
./install.sh   # check Xcode, the iOS Simulator SDK and simctl (installs nothing)
./build.sh     # compile hello.swift into HelloWorld.app
./run.sh       # boot a Simulator, install the app and launch it
```
Para executar apenas a autoverificação que o CI usa: `./run.sh --verify`.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o macOS, o Xcode completo, o SDK `iphonesimulator`, o `simctl` e o `swiftc` | Um app iOS só pode ser compilado com o SDK que acompanha o Xcode; o script informa o que falta e nunca o instala |
| `build.sh` | Compila o `hello.swift` para o Simulator, copia o `Info.plist` e assina o bundle | Um app iOS é um bundle com um `Info.plist`; o script monta esse bundle sem um projeto do Xcode |
| `run.sh` | Inicia o primeiro Simulator de iPhone, instala e executa o app. `--verify` confere se o app imprime `Hello, World!` e termina | O app precisa de um Simulator em execução; `--verify` permite que o CI confira a saída sem que uma pessoa olhe a tela |

## Estrutura de pastas
```text
mobile-ios/
├── README.md      this file
├── install.sh     checks Xcode and the Simulator (never installs)
├── build.sh       compiles hello.swift into HelloWorld.app
├── run.sh         boots the Simulator, installs and launches the app
├── hello.swift    the SwiftUI source code
├── Info.plist     the bundle description (name, identifier, minimum iOS)
└── .gitignore     keeps the built HelloWorld.app out of git
```
Referência de organização: [Placing content in a bundle](https://developer.apple.com/documentation/bundleresources/placing-content-in-a-bundle)
e [Information Property List](https://developer.apple.com/documentation/bundleresources/information-property-list).

## Passo a passo

1. **`import SwiftUI`** importa o framework, como na versão desktop. O mesmo
   código `View` executa no iOS e no macOS.

2. **`@main struct HelloWorldApp: App`**: o atributo `@main` marca o ponto de
   entrada. No iOS, o sistema inicia o processo; o app não recebe uma linha
   de comando de um shell. Compare com a versão desktop, em que o mesmo
   atributo inicia uma aplicação AppKit.

3. **`init()` com `CommandLine.arguments`**: `simctl launch ... --verify`
   repassa `--verify` ao app. O app imprime a saudação e chama `exit(0)`. A
   versão desktop usa a mesma autoverificação.

4. **`WindowGroup { ContentView() }`**: no iOS, o grupo preenche a única cena
   em tela cheia. Não há janela para redimensionar.

5. **`Text("Hello, World!").font(.largeTitle)`**: `.largeTitle` é um estilo
   do Dynamic Type, portanto o tamanho do texto acompanha a configuração de
   acessibilidade do usuário. A versão desktop define um frame fixo.

6. **`build.sh` compila com `xcrun --sdk iphonesimulator swiftc`**: a
   ferramenta `xcrun` escolhe o SDK do Simulator, e o sufixo `-simulator` do
   alvo compila para o Simulator em vez de um dispositivo. A versão desktop
   não precisa escolher um SDK, porque o Mac é o alvo.

7. **`Info.plist`** nomeia o executável (`HelloWorld`), o identificador do
   bundle (`com.example.helloworld.swift`) e a versão mínima do iOS (17.0). O
   iOS não instala nada que não tenha essas chaves.

## Por que esta toolchain
O SwiftUI é o framework de interface da Apple para todas as suas plataformas,
e o Xcode é a IDE e a ferramenta de compilação oficial para o iOS. A Apple
documenta o Simulator como a forma de executar um app sem um dispositivo, na
documentação do Xcode (ver Fontes). Usar o `swiftc` e o `simctl` diretamente
mantém cada etapa da compilação visível nesta pasta. O estudante que depois
abrir o app no Xcode encontrará o mesmo código-fonte e a mesma organização do
bundle.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Apple Silicon, runner de CI (`macos-26`) | ✅ verificado (2026-11-12) | O `ios.yml` executa `install.sh`, `build.sh` e `run.sh --verify` na imagem de runner arm64 e envia uma captura de tela do Simulator |
| macOS Intel (Mac do mantenedor, macOS 26, Xcode 26.5) | ✅ verificado (2026-11-12) | `install.sh`, `build.sh` e `run.sh --verify` passam no iOS 26.5 Simulator x86_64; a captura de tela é deste Mac |
| macOS com Xcode atual (estudante) | ⚠️ não verificado | Espera-se que funcione com os mesmos comandos; não testado |
| Linux (Debian/Ubuntu) | ❌ não disponível | O SDK do iOS e o Simulator existem apenas no Xcode, no macOS |
| Windows (Git Bash / WSL) | ❌ não disponível | O SDK do iOS e o Simulator existem apenas no Xcode, no macOS |

## Saída esperada
`./run.sh --verify` imprime:
```text
==> Run the program (verify mode)
    WHY: --console-pty sends the app's output here; --verify makes the app print and exit.
Hello, World!
com.example.helloworld.swift: 2733
[ok] run.sh --verify: Hello, World! printed by the app
```
`./run.sh` (sem `--verify`) executa o app e abre a janela do Simulator. A
captura de tela abaixo foi feita em um iPhone 17 Simulator (iOS 26.5):

![Captura de tela do Simulator com o app](screenshot.png)

## Fontes
1. SwiftUI. Apple Inc. [developer.apple.com/xcode/swiftui](https://developer.apple.com/xcode/swiftui/) (acessado em 2026-11-11)
2. Running your app on simulated or physical devices. Apple Inc. [developer.apple.com/documentation/xcode/running-your-app-in-simulator-or-on-a-device](https://developer.apple.com/documentation/xcode/running-your-app-in-simulator-or-on-a-device) (acessado em 2026-11-11)
3. Information Property List. Apple Inc. [developer.apple.com/documentation/bundleresources/information-property-list](https://developer.apple.com/documentation/bundleresources/information-property-list) (acessado em 2026-11-11)
4. Xcode. Apple Inc. [developer.apple.com/xcode](https://developer.apple.com/xcode/) (acessado em 2026-11-11)
5. The Swift Programming Language (Swift 6). Apple Inc. [docs.swift.org/latest/documentation/the-swift-programming-language](https://docs.swift.org/latest/documentation/the-swift-programming-language/) (acessado em 2026-11-11)
6. GitHub-hosted runners: macOS labels (`macos-26`). GitHub [docs.github.com/en/actions/reference/runners/github-hosted-runners](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) (acessado em 2026-11-11)
7. Runner images: the Xcode versions installed. The project [actions/runner-images](https://github.com/actions/runner-images) (acessado em 2026-11-11)
8. About billing for GitHub Actions: minutes per runner type. GitHub [docs.github.com/en/billing/concepts/product-billing/github-actions](https://docs.github.com/en/billing/concepts/product-billing/github-actions) (acessado em 2026-11-11)
