---
source: languages/visual-basic/desktop/README.md
source_sha: c50172b0dca8a8d3aa664baa9a4eeafbb7185f98
---
# Visual Basic (VB.NET) · desktop: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Visual Basic (VB.NET)](../README.md)

## O que é
Um programa desktop, escrito em VB.NET, que abre uma janela com o título **Hello, World!**
e o texto **Hello, World!** no meio. A janela é desenhada pelo **Avalonia**, um toolkit de
UI multiplataforma para .NET que o `dotnet restore` baixa do NuGet.
É o mesmo programa de [../../csharp/desktop](../../csharp/desktop/README.md), na
sintaxe do Visual Basic.

**Leia isto primeiro: funciona, mas não é um caminho documentado pela Microsoft nem pelo Avalonia.**
- A página de boas-vindas do Avalonia diz para "Write your UI once in C# or F# with XAML" [1] (tradução livre: "Escreva sua UI uma só vez em C# ou F# com XAML"). Ela
  não cita o Visual Basic; assim, esta pasta não é uma linguagem do Avalonia documentada
  oficialmente. Ela compila e executa, e é só isso que esta pasta afirma.
- A estratégia da Microsoft diz "Visual Basic won't be extended to new workloads" (tradução livre: "O Visual Basic não será estendido a novas cargas de trabalho") e que
  "It's unlikely that support for new workloads, such as web front ends or
  cross-platform UI frameworks, will be added" [2] (tradução livre: "É improvável que o suporte a novas cargas de trabalho, como front-ends web ou frameworks de UI multiplataforma, seja adicionado"). Use esta pasta para ver a sintaxe
  do Visual Basic sobre um toolkit multiplataforma, e não como forma recomendada de começar uma nova aplicação.
- O Windows Forms, a pilha desktop habitual do Visual Basic, é uma tecnologia do Windows [3]; por isso,
  não pode executar na máquina de desenvolvimento macOS (veja a
  [visão geral da linguagem](../README.md#why-the-desktop-version-uses-avalonia)).

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| .NET SDK 10 | 10.0.404, em `~/.dotnet` | o compilador VB.NET, o MSBuild, o runtime do .NET e o `dotnet restore` |
| Avalonia | 12.1.6 (`Avalonia`, `Avalonia.Desktop`, `Avalonia.Themes.Fluent`) | o toolkit de UI; baixado pelo `install.sh` do nuget.org |
| Acesso à internet | apenas na primeira vez | o `dotnet restore` baixa os pacotes para `~/.nuget/packages`, o mesmo cache que o `csharp/desktop` usa |

## Início rápido
```sh
./install.sh   # check for the .NET 10 SDK; download Avalonia (asks before installing)
./build.sh     # compile into bin/Release/net10.0/hello-desktop-vb.dll
./run.sh       # open the window; close it to end the program
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | 1. Verifica a existência de um .NET SDK 10 ou posterior, como em [../cli](../cli/README.md#scripts-explained). 2. Executa `dotnet restore` após perguntar, a menos que `obj/project.assets.json` mostre que os pacotes já foram restaurados. | O Avalonia não faz parte do .NET: o NuGet o baixa. |
| `build.sh` | Executa `dotnet build -c Release --disable-build-servers hello-desktop-vb.vbproj`. | Compila `Program.vb` para IL e copia os arquivos `.dll` e as bibliotecas nativas do Avalonia para `bin/Release/net10.0/`. |
| `run.sh` | Executa `dotnet bin/Release/net10.0/hello-desktop-vb.dll`. `--verify` define `TF_VERIFY=1`: a aplicação imprime o texto quando a janela está aberta e fecha após cerca de 2 segundos. | O runtime do .NET executa a IL; o Avalonia abre uma janela nativa. |
| `dotnet-env.sh` | Define o digest, a pasta de instalação e o `PATH`, e desativa a telemetria (incluído com `source`, não executado). | Compartilhado pelos três scripts. Ele também define `AVALONIA_TELEMETRY_OPTOUT=1`; veja a nota sobre telemetria em [../../csharp/desktop](../../csharp/desktop/README.md#scripts-explained). |

## Estrutura de pastas
```text
desktop/
├── README.md                this file
├── install.sh               checks the .NET SDK; runs dotnet restore
├── dotnet-env.sh            install folder, digest, telemetry settings (sourced)
├── build.sh                 compiles with dotnet build
├── run.sh                   opens the window
├── screenshot.png           the window, for "Expected output" below
├── hello-desktop-vb.vbproj  the project file, with the Avalonia PackageReferences
├── Program.vb               the program: Main, the App class and the window
├── obj/                     created by restore/build; not committed
└── bin/Release/net10.0/     created by build.sh; not committed (about 560 MB)
```
A janela é construída em código, sem arquivo XAML; por isso, o programa inteiro é um único arquivo.

## Passo a passo
Abra [`Program.vb`](Program.vb) e [`hello-desktop-vb.vbproj`](hello-desktop-vb.vbproj).

1. **`<PackageReference Include="Avalonia" Version="12.1.6" />`** lista um pacote NuGet
   com uma versão exata. `<OutputType>WinExe</OutputType>` marca um programa com GUI, e
   `<StartupObject>` indica o módulo `Program` como ponto de entrada.
2. **`Module Program` e `Sub Main(args As String())`**: um módulo do VB.NET contém o
   ponto de entrada, como em [../cli](../cli/). `<STAThread>` é um atributo (entre sinais de menor e maior
   no VB.NET) para o código de UI do Windows.
3. **`AppBuilder.Configure(Of App)() _ .UsePlatformDetect() _ .StartWithClassicDesktopLifetime(args)`**
   indica a classe da aplicação, escolhe o back-end do sistema operacional atual e executa o
   laço de eventos até a janela principal fechar. `Of App` é o argumento de tipo genérico do VB.NET,
   e o `_` no fim de uma linha continua a instrução.
4. **`Public Class App` / `Inherits Application`** é o `extends` do VB.NET.
   **`Overrides Sub Initialize()`** adiciona o tema Fluent; sem um tema, nenhum controle é desenhado.
5. **`TryCast(ApplicationLifetime, IClassicDesktopStyleApplicationLifetime)`** devolve
   `Nothing` (o null do VB.NET) se o tipo não corresponder; por isso, `If desktop IsNot Nothing`
   protege o restante.
6. **`New Window With { .Title = ..., .Content = label }`** cria a janela e define suas
   propriedades em uma única expressão. `Content` é o que a janela mostra: um `TextBlock`, centralizado.
7. **A autoverificação.** Com `TF_VERIFY=1`, `AddHandler window.Opened, Sub(sender, e) ...`
   inscreve uma lambda no evento `Opened`. Ela imprime o texto do rótulo e chama
   `DispatcherTimer.RunOnce` para fechar a janela 2 segundos depois. Quem executa
   `./run.sh` nunca vê isso.

## Por que esta toolchain
- O **Avalonia** é descrito como "an open-source, cross-platform UI framework for building
  applications with .NET" (tradução livre: "um framework de UI de código aberto e multiplataforma para criar aplicações com .NET") que executa no Windows, no macOS e no Linux [1]. Os pacotes têm
  os mesmos três nomes da pasta C# desktop, mas esta pasta fixa uma versão anterior (12.1.6; a
  pasta C# fixa a 12.2.1); por isso, compilar as duas baixa dois conjuntos.
- **Por que não o Windows Forms:** ele é exclusivo do Windows [3]; por isso, não pode ser executado nem verificado aqui.
- **Por que não o C#:** essa pasta já existe; esta mostra o mesmo programa com
  `Module`, `Sub`, `Inherits`, `Overrides`, `With` e `AddHandler`.

## Notas por plataforma
| Plataforma | Situação | Observações |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-25) | .NET SDK 10.0.404, Avalonia 12.1.6. `build.sh`: 0 avisos, 0 erros. `run.sh --verify` imprimiu `Hello, World!` e encerrou com 0. |
| macOS Apple Silicon | ⚠️ não verificado | Mesmos comandos; não executado. |
| Linux | ⚠️ não verificado | Não executado. Instale o SDK com `sudo apt-get install -y dotnet-sdk-10.0` no Ubuntu [4] ou deixe o `install.sh` oferecer o script de instalação da Microsoft; em seguida, `./install.sh && ./build.sh && ./run.sh`. O Avalonia precisa de uma sessão desktop (X11 ou Wayland) [1]. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | Não executado. Instale o SDK com `winget install --id Microsoft.DotNet.SDK.10 -e` no PowerShell, reabra o Git Bash e execute `./install.sh && ./build.sh && ./run.sh`. O WSL não tem janela desktop por padrão. |

## Saída esperada
`./run.sh --verify`:
```text
==> Open the Hello World window
    WHY: the .NET runtime runs the program; Avalonia opens the window and draws the text.
    Self-check: the app prints the text and closes after ~2 seconds.
Hello, World!
```
`./run.sh` abre esta janela:

![A janela do Avalonia com o título "Hello, World!" mostrando "Hello, World!"](screenshot.png)

(Capturada em 2026-11-25 no macOS Intel com `screencapture -x -o -l <window id>`, que
captura apenas esta janela. A janela segue a aparência do sistema.)

## Fontes
1. Welcome to Avalonia. Avalonia Docs. <https://docs.avaloniaui.net/docs/welcome> (acessado em 2026-11-25)
2. Visual Basic language strategy. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/getting-started/strategy> (acessado em 2026-11-25)
3. Windows Forms (WinForms) documentation. Microsoft Learn. <https://learn.microsoft.com/dotnet/desktop/winforms/> (acessado em 2026-11-10)
4. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu-install> (acessado em 2026-11-25)
