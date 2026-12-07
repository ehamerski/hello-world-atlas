---
source: languages/objectivec/desktop/README.md
source_sha: e39b081d049336c725099bca0b04de7d9650e58a
---
# Objective-C · desktop: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Objective-C](../README.md)

## O que é
Uma aplicação desktop para macOS que abre uma janela com "Hello, World!" em
texto em negrito. Construída com o AppKit, o framework de GUI tradicional do
macOS.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Clang | 21.0.0 (Apple clang) | Compila o código-fonte Objective-C com o AppKit |
| Framework AppKit | sistema macOS | Fornece NSWindow, NSTextField e os controles de GUI |

## Início rápido
```sh
./install.sh   # check the toolchain
./build.sh     # compile hello.m → hello
./run.sh       # open the window
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o `clang` com suporte a Objective-C e a presença do macOS | O AppKit exige os SDKs das plataformas Apple; não executa no Linux nem no Windows |
| `build.sh` | Executa `clang hello.m -o hello -framework Cocoa` | Compila a aplicação AppKit em um executável Mach-O vinculado ao Cocoa |
| `run.sh` | Executa `./hello` (abre a janela); `--verify` define `TF_VERIFY=1`, de modo que a aplicação também imprime o texto do rótulo e fecha após cerca de 2 segundos | A autoverificação executa o mesmo código da janela e termina por conta própria |

## Estrutura de pastas
```text
desktop/
├── README.md      this file
├── install.sh     checks the Clang toolchain and macOS
├── build.sh       compiles hello.m
├── run.sh         runs the program
├── screenshot.png the window, for "Expected output" below
└── hello.m        the AppKit source code
```
Referência de organização: [AppKit framework](https://developer.apple.com/documentation/appkit)

## Passo a passo

1. **`#import <Cocoa/Cocoa.h>`** — importa o cabeçalho abrangente do Cocoa, que
   inclui o Foundation e o AppKit. O Cocoa é o conjunto de frameworks de
   aplicação do macOS. Compare com o `import Cocoa` do Swift ou o
   `import javax.swing.*` do Java.

2. **`NSApplication *app = [NSApplication sharedApplication]`** — obtém a
   instância compartilhada da aplicação. O `NSApplication` gerencia o laço de
   eventos, os menus, as janelas e a conexão com o servidor de janelas do
   macOS. Compare com o `Application.launch()` do Java ou o `QApplication` do
   Qt para C++.

3. **`[app setActivationPolicy:NSApplicationActivationPolicyRegular]`** —
   configura a aplicação para aparecer no Dock e poder ser ativada. Sem isso,
   a aplicação executa em segundo plano, sem ícone no Dock. Compare com o
   `app.whenReady()` do Electron ou o `@main` do Swift.

4. **`NSWindow *window = [[NSWindow alloc] initWithContentRect:...]`** — cria
   uma janela com o retângulo e o estilo especificados. A máscara de estilo
   inclui barra de título, botão de fechar, capacidade de redimensionar e
   botão de minimizar. Compare com o `JFrame` do Java ou o `tk.Tk()` do
   Python.

5. **`[window setTitle:@"Hello, World!"]`** — define o texto da barra de título
   da janela. Compare com o `<title>` do HTML ou o `frame.setTitle()` do Java.

6. **`NSTextField *label = [[NSTextField alloc] initWithFrame:...]`** — cria um
   campo de texto (rótulo) posicionado dentro da janela. O quadro especifica x,
   y, largura e altura em pontos. Compare com o `<div>` do HTML ou o `JLabel`
   do Java.

7. **`[label.setFont:[NSFont boldSystemFontOfSize:48]]`** — define a fonte do
   rótulo como a fonte em negrito do sistema, com 48 pontos. O `NSFont` dá
   acesso a todas as fontes instaladas no sistema. Compare com o
   `font-weight: bold; font-size: 48px` do CSS.

8. **`[[window contentView] addSubview:label]`** — adiciona o rótulo como
   subview da content view da janela. O AppKit usa uma hierarquia de views:
   cada view pode conter subviews. Compare com a árvore DOM do HTML ou o
   `frame.add(label)` do Java.

9. **`[app run]`** — inicia o laço de eventos da aplicação. Ele bloqueia até
   que a última janela seja fechada. O laço de eventos processa cliques do
   mouse, entradas do teclado, eventos de temporizador e o gerenciamento de
   janelas. Compare com o `root.mainloop()` do Python ou o `stage.show()` do
   JavaFX.

## Por que esta toolchain
O AppKit é o framework de GUI tradicional do macOS, que remonta ao NeXTSTEP,
na década de 1980. Ele oferece um conjunto abrangente de classes para criar
aplicações nativas do macOS. Embora o SwiftUI seja a alternativa moderna da
Apple, o AppKit continua sendo a base do desenvolvimento para macOS e é muito
usado em bases de código existentes.

No Linux, o [GNUstep] fornece uma implementação compatível do AppKit (GNUstep
GUI), mas ela não é verificada nesta máquina.

Fonte: [AppKit — developer.apple.com](https://developer.apple.com/documentation/appkit)

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-19) | Clang 21.0.0, AppKit pelas Xcode CLI tools |
| macOS Apple Silicon | ⚠️ não verificado | Mesmos comandos; o AppKit é nativo no Apple Silicon |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | Requer o GNUstep; `sudo apt install gnustep-devel`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, nenhum `clang` foi instalado. Em seguida, execute `./build.sh` e `./run.sh`; veja [5] para o pacote. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | Requer o GNUstep pelo WSL. Instale o WSL com `wsl --install` em um PowerShell de administrador [6], abra o shell do Ubuntu, siga os passos do Linux e execute `./build.sh` e `./run.sh` ali. |

## Saída esperada
Uma janela do macOS (600×400) com o título "Hello, World!", que mostra
"Hello, World!" em texto negrito de 48 pt. O texto usa a cor de rótulo do
sistema, portanto é escuro em uma janela clara e claro em uma janela escura; a
captura de tela foi feita no modo escuro.

![A janela com o título "Hello, World!" mostrando o texto "Hello, World!"](screenshot.png)

(Capturada em 2026-11-19 no macOS Intel com `screencapture -x -o -l <window-id> screenshot.png`,
que captura apenas essa janela. Requer a permissão Screen & System Audio
Recording em System Settings → Privacy & Security.)

## Fontes
1. AppKit documentation. Apple Inc. [developer.apple.com/documentation/appkit](https://developer.apple.com/documentation/appkit) (acessado em 2026-11-06)
2. What Is Cocoa? Apple Inc. [developer.apple.com/library/archive](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/CocoaFundamentals/WhatIsCocoa/WhatIsCocoa.html) (acessado em 2026-11-17)
3. Objective-C Programming Language. Apple Inc. [developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) (acessado em 2026-11-06)
4. GNUstep — Open-source Cocoa. [GNUstep](https://www.gnustep.org/) (acessado em 2026-11-06)
5. Package `gnustep-devel` (trixie). Debian. <https://packages.debian.org/stable/gnustep-devel> (acessado em 2026-11-25)
6. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (acessado em 2026-11-25)
