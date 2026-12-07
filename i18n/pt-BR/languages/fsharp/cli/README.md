---
source: languages/fsharp/cli/README.md
source_sha: 2ef6befe005deab03718d0014e32600df2ab9d63
---
# F# · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [F#](../README.md)

## O que é
Um programa de console, escrito em F# 10, que imprime uma linha: `Hello, World!`.
O .NET SDK o compila para a Common Intermediate Language (CIL), e o runtime do
.NET o executa [1][4].

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| .NET SDK (`dotnet`) | 10.0.404 (canal 10.0, instalado em `~/.dotnet`) | compila e executa F#; o F# 10 acompanha o .NET 10 [7] |
| `curl`, `shasum` | ferramentas do sistema macOS | baixam e conferem o `dotnet-install.sh` da Microsoft (somente se o SDK estiver ausente) [5] |

## Início rápido
```sh
./install.sh   # check / install the .NET 10 SDK (asks before installing)
./build.sh     # compile hello.fs into build/hello.dll
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se há um SDK 10 ou mais novo. Se estiver ausente, baixa o `dotnet-install.sh`, confere seu digest SHA-256 e o executa com `--channel 10.0` em `~/.dotnet`. Pergunta antes e nunca usa `sudo` | O F# é compilado pelo .NET SDK |
| `dotnet-env.sh` | Define o digest, a pasta de instalação e o `PATH`, e desliga a telemetria (carregado com `source`, não executado) | compartilhado pelos três scripts, para que encontrem o `dotnet` sem depender do `PATH` do seu shell |
| `build.sh` | Executa `dotnet build hello.fsproj --configuration Debug -o build` | grava `build/hello.dll` [4] |
| `run.sh` | Executa `dotnet build/hello.dll`. `--verify` executa o mesmo comando e termina | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |

## Estrutura de pastas
```text
cli/
├── README.md        this file
├── install.sh       checks / installs the .NET 10 SDK
├── dotnet-env.sh    install folder, digest, telemetry settings (sourced)
├── build.sh         dotnet build -o build
├── run.sh           dotnet build/hello.dll
├── hello.fs         the program
├── hello.fsproj     the project file (Microsoft.NET.Sdk, net10.0)
├── build/           build output, ignored by git
└── obj/             intermediate files, ignored by git
```
Referência de organização: [F# project and console application structure](https://learn.microsoft.com/dotnet/fsharp/get-started/get-started-command-line), Microsoft Learn [6].

## Passo a passo
O `hello.fs`, em ordem:

1. **`printfn "Hello, World!"`** é o programa inteiro. O compilador executa as
   instruções no nível superior do último arquivo, da primeira à última
   linha. Esse é o ponto de entrada implícito [2].
2. **`printfn`** escreve o texto e uma quebra de linha. O `f` vem de
   format: o F# confere a string de formato com seus argumentos na hora de
   compilar [3].
3. A chamada não tem parênteses nem ponto e vírgula. Um nome de função
   seguido de um valor aplica a função ao valor.

O `hello.fsproj` tem um item `Compile`, `hello.fs`, e define `OutputType`
como `Exe`, `TargetFramework` como `net10.0` e `AssemblyName` como `hello`. O
nome do assembly decide o nome do arquivo `hello.dll`.

Diferenças em relação às outras pastas .NET deste repositório:

- O [Visual Basic](../../visual-basic/cli/README.md) precisa de `Module Program` e
  `Sub Main()`. O F# não precisa de nenhum dos dois.
- O F# também tem um ponto de entrada explícito: o atributo `EntryPoint` em
  uma função que recebe os argumentos e devolve o código de saída [2]. Um
  programa que precisa de argumentos ou de um código de saída o usa.
- O arquivo de projeto do F# lista seus arquivos de código-fonte em um item
  `Compile`. O arquivo de projeto do
  [Visual Basic](../../visual-basic/cli/vbcli.vbproj) não tem essa lista.
- O compilador envolve o arquivo em um módulo com o nome do arquivo [8].

Veja a comparação de linguagens em [docs/comparisons.md](../../../docs/comparisons.md).

## Por que esta toolchain
- O F# faz parte do .NET SDK: o F# 10 acompanha o .NET 10 e o Visual Studio
  2026 [7]. O .NET 10 é a versão atual de suporte de longo prazo (LTS), e seu
  SDK mais recente é o 10.0.404 [9]. Um único SDK compila F#, C# e Visual
  Basic, então a etapa de instalação é a mesma das outras pastas .NET [5].
- O comando `dotnet new console -lang "F#"` cria um projeto de console F#
  com um arquivo `Program.fs` e um arquivo `.fsproj` [6]. Esta pasta usa os
  mesmos dois tipos de arquivo, chamados `hello.fs` e `hello.fsproj`.
- O `dotnet build` compila o projeto em um arquivo `.dll` com código IL, com
  um arquivo `.runtimeconfig.json` que nomeia o runtime [4]. O `run.sh`
  passa esse `.dll` ao `dotnet`.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-20) | .NET SDK 10.0.404; `install.sh` (SDK presente), `build.sh`, `run.sh` e `run.sh --verify` executam a partir de um shell limpo |
| macOS Apple Silicon | ⚠️ não verificado | o .NET SDK o suporta; não executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `install.sh` é o mesmo script do macOS. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. Manualmente no Ubuntu: `sudo apt-get install -y dotnet-sdk-10.0` [10]. |
| Windows (Git Bash / WSL) | ✅ verificado no CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25; passou com o .NET 10 SDK da imagem do runner. O `install.sh` não instala o SDK: se ele estiver ausente, aponta para `winget install --id Microsoft.DotNet.SDK.10 -e`. O WSL não foi verificado. |

## Saída esperada
Execute `./run.sh` depois de `./build.sh`. O programa imprime uma linha e
termina com status 0:

```text
Hello, World!
```
O `./run.sh` também imprime suas próprias linhas de etapa antes da saída do programa.

## Fontes
1. F# documentation. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/> (acessado em 2026-11-11)
2. Console applications and explicit entry points. F# language reference. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/language-reference/functions/entry-point> (acessado em 2026-11-11)
3. Plain text formatting. F# language reference. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/language-reference/plaintext-formatting> (acessado em 2026-11-11)
4. `dotnet build` command. .NET CLI. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-build> (acessado em 2026-11-11)
5. `dotnet-install` scripts. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-install-script> (acessado em 2026-11-11)
6. Get started with F# with command-line tools. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/get-started/get-started-command-line> (acessado em 2026-11-11)
7. "What's new in F# 10". Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/whats-new/fsharp-10> (acessado em 2026-11-11)
8. Modules. F# language reference. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/language-reference/modules> (acessado em 2026-11-11)
9. Microsoft .NET release index (release metadata: channel, latest SDK, release type). Microsoft. <https://builds.dotnet.microsoft.com/dotnet/release-metadata/releases-index.json> (acessado em 2026-11-20)
10. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu> (acessado em 2026-11-25)
