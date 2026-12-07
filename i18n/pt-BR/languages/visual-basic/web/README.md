---
source: languages/visual-basic/web/README.md
source_sha: f9219123ed8c4b9ec4ad6817189bbf650a6d405b
---
# Visual Basic (VB.NET) · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Visual Basic (VB.NET)](../README.md)

## O que é
Um servidor web, escrito em VB.NET com o ASP.NET Core, que responde a `GET /` com o
texto `Hello, World!`. Ele escuta em `http://localhost:8080` por padrão; defina `PORT` para
usar outra porta.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| .NET SDK (`dotnet`) | 10.0.404 (canal 10.0, instalado em `~/.dotnet`) | compila e executa o servidor ASP.NET Core |
| `curl` | ferramenta do sistema macOS | o `run.sh --verify` lê a página com ele |
| `shasum` | ferramenta do sistema macOS | verifica o `dotnet-install.sh` da Microsoft (somente se o SDK estiver ausente) |

## Início rápido
```sh
./install.sh   # check / install the .NET 10 SDK (asks before installing)
./build.sh     # compile Program.vb to bin/Debug/net10.0/
./run.sh       # serve on http://localhost:8080 until Ctrl+C
```

Em outro terminal: `curl -i http://localhost:8080/`.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se há um SDK 10 ou posterior. Se ele estiver ausente, baixa o `dotnet-install.sh`, verifica seu digest e instala o SDK em `~/.dotnet` | o servidor precisa do .NET SDK e do runtime |
| `build.sh` | Executa `dotnet build --configuration Debug vbweb.vbproj` | grava o servidor em `bin/` |
| `run.sh` | Serve até Ctrl+C. `--verify` inicia o servidor em segundo plano, lê `/` com `curl` e o encerra | o `verify-all.sh` precisa de um comando que responda e encerre. `--verify` se recusa a iniciar se a porta já responder, de modo que outro programa não consiga passar na verificação |
| `dotnet-env.sh` | Define o digest, a pasta de instalação e o `PATH`, e desativa a telemetria (carregado com `source`, não executado) | compartilhado pelos três scripts |

## Estrutura de pastas
```text
web/
├── README.md          this file
├── install.sh         checks / installs the .NET 10 SDK
├── dotnet-env.sh      install folder, digest, telemetry settings (sourced)
├── build.sh           dotnet build
├── run.sh             serves on PORT (default 8080); --verify
├── Program.vb         the server (WebApplication, MapGet)
├── vbweb.vbproj       the project file (Microsoft.NET.Sdk.Web, net10.0)
├── bin/ and obj/      build output, ignored by git
```
Referência de layout: [ASP.NET Core minimal APIs](https://learn.microsoft.com/aspnet/core/fundamentals/minimal-apis).
O SDK não tem um template web para VB.NET; por isso, o `vbweb.vbproj` é escrito à mão.

## Passo a passo
O `Program.vb`, em ordem:

1. **`Imports System`** e **`Imports Microsoft.AspNetCore.Builder`** trazem os
   nomes de biblioteca usados a seguir.
2. **`WebApplication.CreateBuilder(args)`** prepara o servidor. **`builder.Build()`**
   cria a aplicação.
3. **`app.MapGet("/", Function() "Hello, World!")`** associa uma requisição `GET` para `/` a uma
   função que retorna o texto. O mesmo mapeamento em C# é `app.MapGet("/", () => "Hello, World!")`.
4. **`PORT`** é lida do ambiente; se ela não estiver definida, o servidor usa `8080`.
5. **`app.Run()`** inicia o servidor e bloqueia até que ele seja parado.

Diferença em relação a outras linguagens deste repositório: um tratador é uma expressão
`Function` (a forma de lambda do VB.NET), e o servidor é um único módulo curto.

## Por que esta toolchain
- **As minimal APIs do ASP.NET Core** permitem que um programa curto sirva HTTP sem controllers
  nem uma classe de inicialização [1]. Elas foram adicionadas ao ASP.NET Core no .NET 6 [5].
- **O VB.NET** é compilado pelo .NET 10 SDK, o mesmo SDK do programa `cli` [2].
- **Por que não VB6 nem WinForms:** o IDE do VB6 não tem mais suporte e seu runtime tem
  suporte somente no Windows [3]; o WinForms é exclusivo do Windows [4]; por isso, nenhum dos dois executa no
  macOS nem no Linux.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-20) | `build.sh`, `run.sh --verify` e `curl -i http://localhost:8080/` retornaram `HTTP/1.1 200 OK` com o corpo `Hello, World!` |
| macOS Apple Silicon | ⚠️ não verificado | o .NET SDK oferece suporte; não executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `install.sh` é o mesmo script do macOS. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. Para instalar o SDK manualmente, execute `sudo apt-get update && sudo apt-get install -y dotnet-sdk-10.0` [6]. |
| Windows (Git Bash / WSL) | ✅ verificado no CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25; passou com o .NET 10 SDK da imagem do runner. O `install.sh` não instala o SDK: se ele não existir, indica `winget install Microsoft.DotNet.SDK.10`. O WSL não foi verificado. |

## Saída esperada
O `./run.sh` serve a página. Em outro terminal:
```text
$ curl -i http://localhost:8080/
HTTP/1.1 200 OK
Content-Type: text/plain; charset=utf-8
Server: Kestrel

Hello, World!
```
(Os cabeçalhos `Date` e `Transfer-Encoding` também são impressos; o corpo é a última linha.)
O `./run.sh --verify` imprime as linhas de log do servidor, depois `Hello, World!`, e encerra com status 0.
O `web` não tem captura de tela: a página é texto simples, mostrado acima.

## Fontes
1. ASP.NET Core minimal APIs. Microsoft Learn. <https://learn.microsoft.com/aspnet/core/fundamentals/minimal-apis> (acessado em 2026-11-10)
2. Visual Basic documentation (VB.NET). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/> (acessado em 2026-11-10)
3. "Support Statement for Visual Basic 6.0" (IDE sem suporte desde 8 de abril de 2008; runtime com suporte durante o ciclo de vida de suporte das versões do Windows). Microsoft Learn. <https://learn.microsoft.com/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy> (acessado em 2026-11-20)
4. Windows Forms (WinForms) documentation. Microsoft Learn. <https://learn.microsoft.com/dotnet/desktop/winforms/> (acessado em 2026-11-10)
5. "What's new in ASP.NET Core in .NET 6" (minimal APIs). Microsoft Learn. <https://learn.microsoft.com/aspnet/core/release-notes/aspnetcore-6.0> (acessado em 2026-11-20)
6. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu-install> (acessado em 2026-11-25)
