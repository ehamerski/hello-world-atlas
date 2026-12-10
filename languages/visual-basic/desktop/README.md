# Visual Basic (VB.NET) · desktop: Hello, World!

> Part of [Hello World in many languages](../../../README.md) ·
> Language overview: [Visual Basic (VB.NET)](../README.md)

## What this is
A desktop program, written in VB.NET, that opens a window titled **Hello, World!**
with the text **Hello, World!** in the middle. The window is drawn by **Avalonia**, a
cross-platform UI toolkit for .NET that `dotnet restore` downloads from NuGet.
It is the same program as [../../csharp/desktop](../../csharp/desktop/README.md), in
Visual Basic syntax.

**Read this first: it works, but it is not a path Microsoft or Avalonia documents.**
- Avalonia's welcome page says to "Write your UI once in C# or F# with XAML" [1]. It does
  not name Visual Basic, so this folder is not an officially documented Avalonia
  language. It builds and runs, and that is all this folder claims.
- Microsoft's strategy says "Visual Basic won't be extended to new workloads", and that
  "It's unlikely that support for new workloads, such as web front ends or
  cross-platform UI frameworks, will be added" [2]. Use this folder to see Visual Basic
  syntax over a cross-platform toolkit, not as a recommended way to start a new app.
- Windows Forms, the usual Visual Basic desktop stack, is a Windows technology [3], so
  it cannot run on the macOS development machine (see the
  [language overview](../README.md#why-the-desktop-version-uses-avalonia)).

## Prerequisites
| Tool | Version used (macOS Intel) | Why it is needed |
|---|---|---|
| .NET SDK 10 | 10.0.404, in `~/.dotnet` | the VB.NET compiler, MSBuild, the .NET runtime and `dotnet restore` |
| Avalonia | 12.1.6 (`Avalonia`, `Avalonia.Desktop`, `Avalonia.Themes.Fluent`) | the UI toolkit; downloaded by `install.sh` from nuget.org |
| Internet access | the first time only | `dotnet restore` downloads the packages into `~/.nuget/packages`, the same cache `csharp/desktop` uses |

## Quick start
```sh
./install.sh   # check for the .NET 10 SDK; download Avalonia (asks before installing)
./build.sh     # compile into bin/Release/net10.0/hello-desktop-vb.dll
./run.sh       # open the window; close it to end the program
```

## Scripts explained
| Script | What it does | Why it is needed |
|---|---|---|
| `install.sh` | 1. Checks for a .NET SDK 10 or newer, as in [../cli](../cli/README.md#scripts-explained). 2. Runs `dotnet restore` after asking, unless `obj/project.assets.json` shows the packages are restored. | Avalonia is not part of .NET: NuGet downloads it. |
| `build.sh` | Runs `dotnet build -c Release --disable-build-servers hello-desktop-vb.vbproj`. | Compiles `Program.vb` to IL and copies Avalonia's `.dll` files and native libraries into `bin/Release/net10.0/`. |
| `run.sh` | Runs `dotnet bin/Release/net10.0/hello-desktop-vb.dll`. `--verify` sets `TF_VERIFY=1`: the app prints the text once the window is open and closes after about 2 seconds. | The .NET runtime runs the IL; Avalonia opens a native window. |
| `dotnet-env.sh` | Sets the digest, the install folder and `PATH`, and turns telemetry off (sourced, not run). | Shared by the three scripts. It also sets `AVALONIA_TELEMETRY_OPTOUT=1`; see the telemetry note in [../../csharp/desktop](../../csharp/desktop/README.md#scripts-explained). |

## Folder structure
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
The window is built in code, with no XAML file, so the whole program is one file.

## Step-by-step walkthrough
Open [`Program.vb`](Program.vb) and [`hello-desktop-vb.vbproj`](hello-desktop-vb.vbproj).

1. **`<PackageReference Include="Avalonia" Version="12.1.6" />`** lists a NuGet package
   with an exact version. `<OutputType>WinExe</OutputType>` marks a GUI program, and
   `<StartupObject>` names the `Program` module as the entry point.
2. **`Module Program` and `Sub Main(args As String())`**: a VB.NET module holds the
   entry point, as in [../cli](../cli/). `<STAThread>` is an attribute (angle brackets
   in VB.NET) for Windows UI code.
3. **`AppBuilder.Configure(Of App)() _ .UsePlatformDetect() _ .StartWithClassicDesktopLifetime(args)`**
   names the application class, picks the back end for the current OS and runs the
   event loop until the main window closes. `Of App` is VB.NET's generic type
   argument, and the `_` at the end of a line continues the statement.
4. **`Public Class App` / `Inherits Application`** is VB.NET's `extends`.
   **`Overrides Sub Initialize()`** adds the Fluent theme; without a theme no control is drawn.
5. **`TryCast(ApplicationLifetime, IClassicDesktopStyleApplicationLifetime)`** returns
   `Nothing` (VB.NET's null) if the type does not match, so `If desktop IsNot Nothing`
   guards the rest.
6. **`New Window With { .Title = ..., .Content = label }`** creates the window and sets its
   properties in one expression. `Content` is what the window shows: a `TextBlock`, centered.
7. **The self-check.** With `TF_VERIFY=1`, `AddHandler window.Opened, Sub(sender, e) ...`
   subscribes a lambda to the `Opened` event. It prints the label's text and calls
   `DispatcherTimer.RunOnce` to close the window 2 seconds later. A student running
   `./run.sh` never sees this.

## Why this toolchain
- **Avalonia** is described as "an open-source, cross-platform UI framework for building
  applications with .NET" that runs on Windows, macOS and Linux [1]. The packages have the same
  three names as in the C# desktop folder, but this folder pins an earlier version (12.1.6; the
  C# folder pins 12.2.1), so building both downloads two sets.
- **Why not Windows Forms:** it is Windows-only [3], so it cannot be run or checked here.
- **Why not C#:** that folder exists already; this one shows the same program with
  `Module`, `Sub`, `Inherits`, `Overrides`, `With` and `AddHandler`.

## Platform notes
| Platform | Status | Notes |
|---|---|---|
| macOS Intel | ✅ verified (2026-11-25) | .NET SDK 10.0.404, Avalonia 12.1.6. `build.sh`: 0 warnings, 0 errors. `run.sh --verify` printed `Hello, World!` and exited 0. |
| macOS Apple Silicon | ⚠️ not verified | Same commands; not run. |
| Linux | ✅ verified in CI (2026-12-08) | GitHub Actions `ubuntu-latest` (Ubuntu 26.04, x86_64). `install.sh` is the same script as on macOS: when no .NET 10 SDK is found it offers Microsoft's `dotnet-install.sh` [4]. By hand on Ubuntu, run `sudo apt-get install -y dotnet-sdk-10.0`. Avalonia needs a desktop session (X11 or Wayland) [1]; CI ran the program with `TF_VERIFY=1`, which closes it after about 2 seconds. |
| Windows (Git Bash / WSL) | ✅ verified in CI (2026-12-08) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash. If no .NET 10 SDK is found, `install.sh` does not install it: it prints `winget install --id Microsoft.DotNet.SDK.10 -e` and stops. Run that in PowerShell, reopen Git Bash, then `./install.sh && ./build.sh && ./run.sh`. WSL has no desktop window by default. |

## Expected output
`./run.sh --verify`:
```text
==> Open the Hello World window
    WHY: the .NET runtime runs the program; Avalonia opens the window and draws the text.
    Self-check: the app prints the text and closes after ~2 seconds.
Hello, World!
```
`./run.sh` opens this window:

![The Avalonia window titled "Hello, World!" showing "Hello, World!"](screenshot.png)

(Taken on 2026-11-25 on macOS Intel with `screencapture -x -o -l <window id>`, which
captures only this window. The window follows the system appearance.)

## Sources
1. Welcome to Avalonia. Avalonia Docs. <https://docs.avaloniaui.net/docs/welcome> (accessed 2026-11-25)
2. Visual Basic language strategy. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/getting-started/strategy> (accessed 2026-11-25)
3. Windows Forms (WinForms) documentation. Microsoft Learn. <https://learn.microsoft.com/dotnet/desktop/winforms/> (accessed 2026-11-10)
4. Install .NET on Ubuntu. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/install/linux-ubuntu-install> (accessed 2026-11-25)
