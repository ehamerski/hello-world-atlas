---
source: languages/visual-basic/cli/README.md
source_sha: 3b1e81c225d217475037ef98951444d3644bc49a
---
# Visual Basic (VB.NET) · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Visual Basic (VB.NET)](../README.md)

## O que é
Um programa de console, escrito em VB.NET, que imprime uma linha: `Hello, World!`. O
.NET SDK o compila para a Common Intermediate Language (CIL), e o runtime do .NET o executa.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| .NET SDK (`dotnet`) | 10.0.404 (canal 10.0, instalado em `~/.dotnet`) | compila e executa o VB.NET |
| `curl`, `shasum` | ferramentas do sistema macOS | baixam e verificam o `dotnet-install.sh` da Microsoft (somente se o SDK estiver ausente) |

## Início rápido
```sh
./install.sh   # check / install the .NET 10 SDK (asks before installing)
./build.sh     # compile Program.vb to bin/Debug/net10.0/
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se há um SDK 10 ou posterior. Se ele estiver ausente, baixa o `dotnet-install.sh`, verifica seu digest SHA-256 e o executa com `--channel 10.0` em `~/.dotnet` | o VB.NET é compilado pelo .NET SDK |
| `build.sh` | Executa `dotnet build --configuration Debug vbcli.vbproj` | grava o programa em `bin/` |
| `run.sh` | Executa `dotnet run --no-build --project vbcli.vbproj`. `--verify` executa a mesma verificação e encerra | o `verify-all.sh` precisa de um comando que imprima `Hello, World!` e encerre |
| `dotnet-env.sh` | Define o digest, a pasta de instalação e o `PATH`, e desativa a telemetria (carregado com `source`, não executado) | compartilhado pelos três scripts |

## Estrutura de pastas
```text
cli/
├── README.md          this file
├── install.sh         checks / installs the .NET 10 SDK
├── dotnet-env.sh      install folder, digest, telemetry settings (sourced)
├── build.sh           dotnet build
├── run.sh             dotnet run --no-build
├── Program.vb         the program (module Program, Sub Main)
├── vbcli.vbproj       the project file (Microsoft.NET.Sdk, net10.0)
├── bin/ and obj/      build output, ignored by git
```
Referência de layout: o formato do arquivo de projeto do .NET, [Microsoft Learn](https://learn.microsoft.com/dotnet/core/project-sdk/overview).

## Passo a passo
O `Program.vb`, em ordem:

1. **`Module Program`** declara um módulo: o contêiner do VB.NET para código que não está
   associado a um objeto, como uma classe com apenas membros estáticos.
2. **`Sub Main()`** é o ponto de entrada de uma aplicação de console. Ele executa primeiro.
3. **`Console.WriteLine("Hello, World!")`** escreve o texto e uma quebra de linha.
4. **`End Sub`** e **`End Module`** fecham os blocos. O VB.NET usa palavras, não chaves.

Diferenças em relação a outras linguagens deste repositório: os blocos terminam com palavras
(`End Sub`), e os comentários começam com um apóstrofo (`'`).

## Por que esta toolchain
- **VB.NET** é o Visual Basic atual. Ele é compilado pelo .NET SDK, e o
  comando `dotnet` do SDK o compila e o executa [1][2].
- **Visual Basic 6** (a linguagem clássica): seu IDE não tem mais suporte, e seu
  runtime tem suporte somente no Windows; por isso, ele não é usado aqui [3].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-20) | `install.sh` (SDK já presente), `build.sh`, `run.sh --verify` |
| macOS Apple Silicon | ⚠️ não verificado | o .NET SDK oferece suporte; não executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `install.sh` é o mesmo script do macOS. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. Para instalar o SDK manualmente, execute `sudo apt-get update && sudo apt-get install -y dotnet-sdk-10.0` [4]. |
| Windows (Git Bash / WSL) | ✅ verificado no CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25; passou com o .NET 10 SDK da imagem do runner. O `install.sh` não instala o SDK: se ele não existir, indica `winget install Microsoft.DotNet.SDK.10`. O WSL não foi verificado. |

## Saída esperada
O `./run.sh` (após o `./build.sh`) imprime uma linha e encerra com status 0:
```text
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. Visual Basic documentation (VB.NET). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/> (acessado em 2026-11-10)
2. .NET SDK installation and the dotnet-install script. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-install-script> (acessado em 2026-11-10)
3. "Support Statement for Visual Basic 6.0" (IDE sem suporte desde 8 de abril de 2008; runtime com suporte durante o ciclo de vida de suporte das versões do Windows). Microsoft Learn. <https://learn.microsoft.com/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy> (acessado em 2026-11-20)
4. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu-install> (acessado em 2026-11-25)
