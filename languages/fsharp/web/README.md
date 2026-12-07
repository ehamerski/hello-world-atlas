# F# · web: Hello, World!

> Part of [Hello World in many languages](../../../README.md) ·
> Language overview: [F#](../README.md)

## What this is
A web server written in F# 10 with **ASP.NET Core**. It listens on
`http://localhost:8080` (or `$PORT`) and answers `GET /` with the HTML
`<p>Hello, World!</p>`, which a browser shows as **Hello, World!**

The server builds the HTML itself; there is no separate front end. The
program is a *minimal API*, the style Microsoft recommends for new ASP.NET
Core projects [1].

## Prerequisites
| Tool | Version used (macOS Intel) | Why it is needed |
|---|---|---|
| .NET SDK (`dotnet`) | 10.0.404 (in `~/.dotnet`) | the F# compiler, MSBuild, the runtime, and ASP.NET Core |
| `curl` | system `curl` | only for `./run.sh --verify` and for testing by hand |

## Quick start
```sh
./install.sh   # check / install the .NET 10 SDK (asks before installing)
./build.sh     # compile Program.fs into build/hello-web.dll
./run.sh       # serve on http://localhost:8080 until Ctrl+C
```
Another port: `PORT=9000 ./run.sh`.

## Scripts explained
| Script | What it does | Why it is needed |
|---|---|---|
| `install.sh` | Same as [../cli](../cli/README.md#scripts-explained): checks for an SDK 10 or newer and offers Microsoft's `dotnet-install.sh` (asks first, no `sudo`) | F# is compiled by the .NET SDK |
| `dotnet-env.sh` | Sets the digest, the install folder, and `PATH`, and turns telemetry off (sourced, not run) | shared by the three scripts |
| `build.sh` | Runs `dotnet build hello-web.fsproj --configuration Debug --disable-build-servers -o build` | writes `build/hello-web.dll` [2] |
| `run.sh` | Runs `dotnet build/hello-web.dll`. `--verify` starts it in the background, fetches `/` once with `curl`, then stops it (a `trap` ensures that) | `verify-all.sh` needs a command that prints `Hello, World!` and exits |

## Folder structure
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
`appsettings.json` is read at startup from the current folder.
`"Microsoft.AspNetCore": "Warning"` hides the framework's log line for each
request. JSON has no comments, so the explanation is here.

## Step-by-step walkthrough
Open [`Program.fs`](Program.fs) and [`hello-web.fsproj`](hello-web.fsproj).

1. **`<Project Sdk="Microsoft.NET.Sdk.Web">`** is the one real difference
   from [../cli](../cli/hello.fsproj): the Web SDK adds ASP.NET Core.
2. **`[<EntryPoint>] let main args`** is the explicit entry point: a function
   that takes the arguments and returns the exit code [3]. The program
   needs the arguments for the builder, so it does not use the implicit
   entry point of [../cli](../cli/hello.fs).
3. **`WebApplication.CreateBuilder(args)` and `builder.Build()`** create the
   application with default configuration, logging and web server.
4. **`app.MapGet("/", Func<IResult>(fun () -> ...)) |> ignore`** maps `GET /`
   to a function. ASP.NET Core expects a .NET delegate, so the F# lambda is
   wrapped in `Func<IResult>`. `Results.Content` sends the text with the
   content type `text/html`; a plain string would be sent as `text/plain`
   and the browser would show the tags. `MapGet` returns a builder object,
   and `|> ignore` discards it, because F# warns about a value that is not
   used.
5. **`match Environment.GetEnvironmentVariable "PORT" with`** reads the
   port and falls back to `8080` when the variable is not set or is empty.
6. **`app.Run($"http://127.0.0.1:{port}")`** starts the server on that
   address and blocks until Ctrl+C. `127.0.0.1` means only this computer
   can connect. `$"..."` is an interpolated string. Then `main` returns `0`.

## Why this toolchain
- **Minimal APIs** are "the recommended approach for building fast HTTP APIs
  with ASP.NET Core" and "For new projects, we recommend using Minimal
  APIs" [1]. Microsoft's examples are in C#; this folder writes the same
  calls in F#.
- **No extra packages**: the build downloads nothing from NuGet. ASP.NET Core
  comes with the SDK, as in [C#](../../csharp/web/README.md).

## Platform notes
| Platform | Status | Notes |
|---|---|---|
| macOS Intel | ✅ verified (2026-11-24) | .NET SDK 10.0.404; `build.sh` and `run.sh --verify` run |
| macOS Apple Silicon | ⚠️ not verified | the .NET SDK supports it; not run |
| Linux (Debian/Ubuntu) | ✅ verified in a container (2026-11-25) | `install.sh` is the same script as on macOS. Run in an Ubuntu 24.04 container (x86_64) on 2026-11-25 with `verify-all.sh --install`; passed. Not run in CI. By hand on Ubuntu: `sudo apt-get install -y dotnet-sdk-10.0` [4]. |
| Windows (Git Bash / WSL) | ✅ verified in CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` on 2026-11-25; passed with the .NET 10 SDK of the runner image. `install.sh` does not install the SDK: if it is missing, it points to `winget install --id Microsoft.DotNet.SDK.10 -e`. WSL not verified. |

## Expected output
`./run.sh --verify` prints its step lines, the server's start-up log, and
then the page:
```text
<p>Hello, World!</p>
```
By hand, with `./run.sh` running:
```text
$ curl -i http://localhost:8080/
HTTP/1.1 200 OK
Content-Length: 20
Content-Type: text/html
Server: Kestrel

<p>Hello, World!</p>
```
The browser shows: **Hello, World!**

![The page at http://localhost:8080/ showing "Hello, World!"](screenshot.png)

(Taken on 2026-11-24 with headless Google Chrome:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)

## Sources
1. APIs overview (Minimal APIs and controllers). Microsoft Learn. <https://learn.microsoft.com/aspnet/core/fundamentals/minimal-apis/overview> (accessed 2026-11-24)
2. `dotnet build` command. .NET CLI. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-build> (accessed 2026-11-11)
3. Console applications and explicit entry points. F# language reference. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/language-reference/functions/entry-point> (accessed 2026-11-11)
4. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu> (accessed 2026-11-25)
