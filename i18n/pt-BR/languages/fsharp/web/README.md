---
source: languages/fsharp/web/README.md
source_sha: d61def91bb6f908b8265654da4b0687985bfd90d
---
# F# · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [F#](../README.md)

## O que é
Um servidor web escrito em F# 10 com o **ASP.NET Core**. Ele escuta em
`http://localhost:8080` (ou em `$PORT`) e responde a `GET /` com o HTML
`<p>Hello, World!</p>`, que o navegador exibe como **Hello, World!**

O servidor monta o HTML por conta própria; não há front end separado. O
programa é uma *minimal API*, o estilo que a Microsoft recomenda para novos
projetos ASP.NET Core [1].

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| .NET SDK (`dotnet`) | 10.0.404 (em `~/.dotnet`) | o compilador F#, o MSBuild, o runtime e o ASP.NET Core |
| `curl` | `curl` do sistema | somente para `./run.sh --verify` e para testar manualmente |

## Início rápido
```sh
./install.sh   # check / install the .NET 10 SDK (asks before installing)
./build.sh     # compile Program.fs into build/hello-web.dll
./run.sh       # serve on http://localhost:8080 until Ctrl+C
```
Outra porta: `PORT=9000 ./run.sh`.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | O mesmo que em [../cli](../cli/README.md#scripts-explained): verifica se há um SDK 10 ou posterior e oferece o `dotnet-install.sh` da Microsoft (pergunta antes, sem `sudo`) | o F# é compilado pelo .NET SDK |
| `dotnet-env.sh` | Define o digest, a pasta de instalação e o `PATH`, e desativa a telemetria (carregado com `source`, não executado) | compartilhado pelos três scripts |
| `build.sh` | Executa `dotnet build hello-web.fsproj --configuration Debug --disable-build-servers -o build` | grava `build/hello-web.dll` [2] |
| `run.sh` | Executa `dotnet build/hello-web.dll`. `--verify` o inicia em segundo plano, lê `/` uma vez com `curl` e então o encerra (um `trap` garante isso) | o `verify-all.sh` precisa de um comando que imprima `Hello, World!` e encerre |

## Estrutura de pastas
```text
web/
├── README.md          this file
├── install.sh         checks / installs the .NET 10 SDK
├── dotnet-env.sh      install folder, digest, telemetry settings (sourced)
├── build.sh           dotnet build -o build
├── run.sh             starts the server
├── screenshot.png     the page in a browser, for "Expected output" below
├── hello-web.fsproj   the project file, using the Web SDK
├── Program.fs         the server
├── appsettings.json   configuration: log levels
├── build/             build output, ignored by git
└── obj/               intermediate files, ignored by git
```
O `appsettings.json` é lido na inicialização, a partir da pasta atual.
`"Microsoft.AspNetCore": "Warning"` oculta a linha de log que o framework
escreve a cada requisição. O JSON não admite comentários, por isso a
explicação está aqui.

## Passo a passo
Abra [`Program.fs`](Program.fs) e [`hello-web.fsproj`](hello-web.fsproj).

1. **`<Project Sdk="Microsoft.NET.Sdk.Web">`** é a única diferença real em
   relação a [../cli](../cli/hello.fsproj): o Web SDK adiciona o ASP.NET Core.
2. **`[<EntryPoint>] let main args`** é o ponto de entrada explícito: uma
   função que recebe os argumentos e devolve o código de saída [3]. O programa
   precisa dos argumentos para o builder, então não usa o ponto de entrada
   implícito de [../cli](../cli/hello.fs).
3. **`WebApplication.CreateBuilder(args)` e `builder.Build()`** criam a
   aplicação com a configuração, o log e o servidor web padrão.
4. **`app.MapGet("/", Func<IResult>(fun () -> ...)) |> ignore`** mapeia
   `GET /` para uma função. O ASP.NET Core espera um delegate do .NET, por isso
   a lambda do F# é envolvida em `Func<IResult>`. O `Results.Content` envia o
   texto com o tipo de conteúdo `text/html`; uma string simples seria enviada
   como `text/plain` e o navegador mostraria as tags. O `MapGet` devolve um
   objeto builder, e o `|> ignore` o descarta, porque o F# emite um aviso
   quando um valor não é usado.
5. **`match Environment.GetEnvironmentVariable "PORT" with`** lê a porta e
   recorre a `8080` quando a variável não está definida ou está vazia.
6. **`app.Run($"http://127.0.0.1:{port}")`** inicia o servidor nesse endereço
   e bloqueia até Ctrl+C. `127.0.0.1` significa que só este computador pode se
   conectar. `$"..."` é uma string interpolada. Em seguida, `main` devolve `0`.

## Por que esta toolchain
- **Minimal APIs** são "the recommended approach for building fast HTTP APIs
  with ASP.NET Core" ("a abordagem recomendada para criar APIs HTTP rápidas
  com o ASP.NET Core") e "For new projects, we recommend using Minimal APIs"
  ("Para novos projetos, recomendamos usar Minimal APIs") [1]. Os exemplos da
  Microsoft estão em C#; esta pasta escreve as mesmas chamadas em F#.
- **Sem pacotes extras**: o build não baixa nada do NuGet. O ASP.NET Core vem
  com o SDK, como em [C#](../../csharp/web/README.md).

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-24) | .NET SDK 10.0.404; `build.sh` e `run.sh --verify` funcionam |
| macOS Apple Silicon | ⚠️ não verificado | o .NET SDK o suporta; não foi executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `install.sh` é o mesmo script do macOS. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. Manualmente no Ubuntu: `sudo apt-get install -y dotnet-sdk-10.0` [4]. |
| Windows (Git Bash / WSL) | ✅ verificado no CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25; passou com o .NET 10 SDK da imagem do runner. O `install.sh` não instala o SDK: se ele estiver ausente, aponta para `winget install --id Microsoft.DotNet.SDK.10 -e`. O WSL não foi verificado. |

## Saída esperada
`./run.sh --verify` imprime suas linhas de etapa, o log de inicialização do
servidor e, então, a página:
```text
<p>Hello, World!</p>
```
Manualmente, com o `./run.sh` em execução:
```text
$ curl -i http://localhost:8080/
HTTP/1.1 200 OK
Content-Length: 20
Content-Type: text/html
Server: Kestrel

<p>Hello, World!</p>
```
O navegador mostra: **Hello, World!**

![A página em http://localhost:8080/ mostrando "Hello, World!"](screenshot.png)

(Capturada em 2026-11-24 com o Google Chrome em modo headless:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)

## Fontes
1. APIs overview (Minimal APIs and controllers). Microsoft Learn. <https://learn.microsoft.com/aspnet/core/fundamentals/minimal-apis/overview> (acessado em 2026-11-24)
2. `dotnet build` command. .NET CLI. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-build> (acessado em 2026-11-11)
3. Console applications and explicit entry points. F# language reference. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/language-reference/functions/entry-point> (acessado em 2026-11-11)
4. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu> (acessado em 2026-11-25)
