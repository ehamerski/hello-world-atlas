# Platform support

This page says where the programs in this repository are known to work,
how that is checked, and what is not checked. To run the programs on your
own machine, see [Run it on Linux](#run-it-on-linux) and
[Run it on Windows](#run-it-on-windows).

## Summary
| Platform | Status |
|---|---|
| macOS on Intel (x86-64) | ✅ verified on the development machine (each README's Platform notes give the date) |
| macOS on Apple Silicon | ⚠️ not verified, except the [Swift iOS app](../languages/swift/mobile-ios/README.md) on a CI runner |
| Linux (Ubuntu, x86-64) | ✅ verified in CI on 2026-11-06: the 67 implementations in that run. ⚠️ Not verified in CI: the implementations added after it |
| Windows (Git Bash) | ✅ verified in CI on 2026-11-06: the 66 implementations in that run (the [Lua desktop app](../languages/lua/desktop/README.md) was skipped). ⚠️ Not verified in CI: the implementations added after it |
| Windows (WSL) | ⚠️ not verified |

**Verified** means that the implementation was installed, built and run
on that platform and printed or showed `Hello, World!`. **Verified in CI**
means the same check ran on a GitHub-hosted virtual machine, on the date
given (see [Linux and Windows in CI](#linux-and-windows-in-ci)). **Not verified**
means the README gives the commands for that platform, taken from the
toolchain's official documentation, but nobody has run them there yet.
Every implementation README has a **Platform notes** table with the exact
status, date and commands for each platform.

## How an implementation is checked
`scripts/verify-all.sh` runs every implementation folder the way a reader
would, and passes it only when every step exits with status 0 and the
output contains `Hello, World!`:
1. `install.sh`, which checks the toolchain (and asks before installing
   anything);
2. `build.sh`, for compiled languages;
3. `run.sh --verify`, a self-check that ends by itself:

| Category | What `run.sh --verify` does |
|---|---|
| cli | runs the program; it prints `Hello, World!` |
| desktop | opens the window; the program prints `Hello, World!` and closes the window after about 2 seconds |
| web | starts the server, fetches the page with `curl`, prints the answer and stops the server |

You can run it yourself, for every folder or for one:
```sh
scripts/verify-all.sh
scripts/verify-all.sh python/cli
```

Web implementations run on their own free ports (from 18000, so a server
you started on 8080 does not interfere), and `verify-all.sh` stops whatever
each folder leaves running, also when you press Ctrl+C.

## Run it on Linux
These steps follow the official documentation of each tool (see
[Sources](#sources)). They are not a test result. The Linux commands were
run only where this page says so: in an Ubuntu 24.04 container, by
`scripts/linux-container/run.sh`, for the implementations whose Linux row
in the README says so.

1. Install Git. The Pro Git book gives this command for Debian-based
   systems such as Ubuntu [1]:
   ```sh
   sudo apt install git-all
   ```
2. Update the package lists, then install what you need. `apt-get update`
   "is used to resynchronize the package index files from their
   sources"; `apt-get install` takes one or more package names [2]:
   ```sh
   sudo apt-get update
   sudo apt-get install <package>
   ```
   Each implementation's README names the package in its Platform notes
   row.
3. Clone the repository and open one implementation folder:
   ```sh
   git clone <repository-url>
   cd <repository-folder>/languages/<language>/<category>
   ```
4. Run the three scripts:
   ```sh
   ./install.sh && ./build.sh && ./run.sh
   ```
   Compiled languages have a `build.sh`; the others do not, so skip it
   for those.

**What `install.sh` asks.** It checks that the toolchain is present. If a
tool or a package is missing, it prints the install command and asks
`Run it now? [y/N]` before it runs anything. If you answer no, it prints
the command so that you can run it yourself, then run `./install.sh`
again. Set `TF_NONINTERACTIVE=1` and it never asks: it only reports and
prints the commands. Set `TF_ASSUME_YES=1` and it answers yes to every
question.

**Web programs.** A web program listens on the port in the `PORT`
variable, and on 8080 when `PORT` is not set. To use another port:
```sh
PORT=9000 ./run.sh
```
Then open `http://localhost:9000/` in a browser. Stop the server with
Ctrl+C.

**Desktop programs.** They open a window, so they need a graphical
session. On a machine without one, such as a server or a container, the
CI checks use a virtual X display (Xvfb) through `xvfb-run`; see
[Linux and Windows in CI](#linux-and-windows-in-ci) and
`scripts/linux-container/`.

## Run it on Windows
You have two routes. Both run the same `.sh` files.

- **Git Bash.** Git for Windows "provides a BASH emulation used to run
  Git from the command line" [3]. You install Git for Windows and open
  Git Bash. The scripts run there.
- **WSL.** The Windows Subsystem for Linux lets you "install a Linux
  distribution (such as Ubuntu...) and use Linux applications, utilities,
  and Bash command-line tools directly on Windows" [4]. Inside it you
  follow [Run it on Linux](#run-it-on-linux).

| | Git Bash | WSL |
|---|---|---|
| What you get | A Bash emulation that comes with Git for Windows [3] | A Linux distribution, Ubuntu by default [4] |
| Install | Download Git for Windows [3] | `wsl --install` in an administrator PowerShell, then restart [4] |
| Toolchains | Windows installers, for example with `winget` [5] | Linux packages with `apt-get`, as in the Linux steps |
| Verified here | Yes, in CI on 2026-11-06 for the implementations in that run | No |
| Choose it when | You want the Windows versions of the tools | You want the Linux steps and the Linux package names |

**Git Bash.** Download Git for Windows from the official page, or install
it with winget [3][6]:
```sh
winget install --id Git.Git -e --source winget
```
The Git for Windows page notes that the `Git.Git` winget package is not
maintained by the Git for Windows project and might deviate from the
latest official version [3]. Open Git Bash, then clone and run as on
Linux:
```sh
git clone <repository-url>
cd <repository-folder>/languages/<language>/<category>
./install.sh && ./build.sh && ./run.sh
```

**Installing toolchains with winget.** `winget` searches for and installs
applications with `winget search <appname>` and `winget install <appname>`
[5]. It is available on Windows 10 version 1809 or later and on Windows
11 [5]. Some installers ask for administrator rights [5]. After an
install, open a new Git Bash window so that it sees the new `PATH`.

**Line endings.** Pro Git says that on Windows, setting `core.autocrlf` to
`true` converts LF to CRLF on checkout [7]. A shell script with CRLF line
endings fails in `sh`, so the repository's `.gitattributes` keeps LF in
every checkout. You need no setting of your own.

**WSL.** In an administrator PowerShell run `wsl --install`, then restart
the computer. This enables WSL and installs Ubuntu. When you first open
Ubuntu, you create a user name and a password [4]. Then follow
[Run it on Linux](#run-it-on-linux) inside the Ubuntu window.

**Web programs.** Use `PORT` exactly as on Linux. With WSL, the Microsoft
documentation says that an app running in the Linux distribution is
reachable from a Windows browser at `localhost` [8]. The same page notes
that this holds in the default NAT mode.

**Exact commands per platform.** Each implementation README has a
**Platform notes** table with one row for Linux and one for Windows. That
row gives the install command for that toolchain and the run command.
Read it before you start.

## Last full check
The last full check ran on 2026-12-07 on macOS 26.7.3, Intel x86-64,
with `scripts/verify-all.sh` over all folders. Each `install.sh` only
checked what was installed and did not install anything. The first pass
gave:

```text
Summary: 98 passed, 5 failed, 0 skipped on macos-intel, 1 documented only
```

Four of the five failures were local, not in the repository: the
libraries already installed on the machine were older than the versions
pinned in the updated lock files (Elixir web, Ruby web, Ruby on Rails,
Visual Basic desktop). Each passed when run again with
`scripts/verify-all.sh --install <folder>`, which lets `install.sh`
fetch the pinned versions. The fifth was a real defect: after a JavaFX
update, the Java desktop app found two versions of the same library in
its build folder and did not start. Its `build.sh` now clears that folder
first, and the app passes. Result after the fix and the reruns:

```text
103 passed, 0 failed, 1 documented only
```

The one **documented only** folder is
[CLRS pseudocode](../languages/pseudocode/clrs/README.md): it is a
textbook notation with no interpreter, so there is nothing to run. Each
implementation's current status is in the table of
[all implementations](../languages/README.md#all-implementations).

## Linux and Windows in CI
The workflow [`.github/workflows/ci-matrix.yml`](../.github/workflows/ci-matrix.yml)
runs the same check on GitHub Actions, one job per language and per
system:

```sh
scripts/verify-all.sh --install languages/<language>
```

`--install` lets `install.sh` install what is missing without asking,
because each runner is a fresh virtual machine that is thrown away after
the job. On Linux, desktop programs draw into a virtual X display (Xvfb).
Some toolchains are already on the runner images (for example Go,
.NET, Node.js, PHP, Python and Rust). For those, `install.sh` only checks
the version it finds; on a machine without them it prints the install
steps and stops, as each README's Platform notes say.
Folders that cannot run on one system are listed, with the reason and a
source, in [`ci/skip.yml`](../ci/skip.yml), and `verify-all.sh` prints
them as skipped. There is one: the Lua desktop app on Windows. The
runner has no GPU, and LÖVE needs OpenGL 2.1 or later.

The last run that passed was on 2026-11-06, on the `develop` branch; it
ran every implementation that existed on that day. Of the later runs, one
checked some implementations and is described below the table; the others
stopped before any implementation ran, so they verify nothing:

| Runner label | Image | Result |
|---|---|---|
| `ubuntu-latest` | Ubuntu 26.04, x86-64 | 67 passed, 0 failed, 1 documented only |
| `windows-latest` | Windows Server 2025, Git Bash | 66 passed, 0 failed, 1 skipped, 1 documented only |

Two smaller checks ran on 2026-11-25:

- **Windows, in CI.** One manual run of the same workflow, on a branch of the
  repository, ran 13 language jobs on `windows-latest`. Four passed:
  `bash`, `fsharp`, `r` and `visual-basic`, which cover Bash cli, F# cli
  and web, R cli, and Visual Basic cli and web. The other nine failed, and
  the README of each affected implementation says why (for example, that
  `install.sh` found a missing toolchain). Those implementations are **not
  verified** on Windows.
- **Linux, in a container.** `scripts/linux-container/run.sh` ran
  `verify-all.sh --install` in an Ubuntu 24.04 container (x86-64) for
  32 implementations. Eleven passed; the Linux row of each of the others
  says what stopped it.

The implementations added after 2026-11-06 and not covered by either check
(for example the Dart, Swift,
Objective-C and Smalltalk folders) are **not verified in CI**: their
Linux and Windows rows say **not verified**, and their macOS Intel row
gives the result on the development machine. An implementation that
passed on 2026-11-06 may have changed since; its macOS Intel row gives
the date of its latest check. Each README's Platform notes table says
which case applies.

The runner labels and the software on each image are listed in the
[GitHub Actions runner images](https://github.com/actions/runner-images)
repository. On Windows, `bash` in a workflow is the Git Bash that comes
with the image
([workflow syntax: `defaults.run.shell`](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#defaultsrunshell)).

## Known limits
- **Three verified platforms.** macOS on Intel is verified on the
  development machine; Linux (Ubuntu on x86-64) and Windows (Git Bash)
  were verified in CI on 2026-11-06, for the implementations that existed
  then. macOS on Apple Silicon, other Linux distributions,
  Linux on ARM and WSL are documented, not tested.
- **The machine already had the toolchains.** The clean clone ran on a
  computer that already had the compilers installed. `install.sh` did
  install every per-project dependency (npm, Maven, Cargo, NuGet and
  others) into the fresh clone, and it suggests the system install for
  anything that is missing. A machine with no toolchains at all has not
  been tested.
- **Desktop windows are checked by the program itself.**
  `run.sh --verify` opens and closes the window automatically. The
  screenshots in the desktop READMEs were taken and checked by eye.
- **Market figures age.** The TIOBE and Stack Overflow numbers in the
  language pages are dated ("October 2026", "2026"), and each source has
  its access date, as [About the sources](sources.md) requires.

If you run an implementation on a platform marked **not verified**,
please report the result; see [CONTRIBUTING.md](../CONTRIBUTING.md).

## Sources
The steps in the two walk-throughs come from these pages. Each was read
on 2026-11-25.

1. Pro Git, "Installing Git". <https://git-scm.com/book/en/v2/Getting-Started-Installing-Git> (accessed 2026-11-25)
2. `apt-get(8)`, Ubuntu 24.04 (noble) manual pages. <https://manpages.ubuntu.com/manpages/noble/man8/apt-get.8.html> (accessed 2026-11-25)
3. Git for Windows, "Download for Windows" and home page. <https://git-scm.com/install/windows> and <https://gitforwindows.org> (accessed 2026-11-25)
4. "Install WSL". Microsoft Learn. <https://learn.microsoft.com/en-us/windows/wsl/install> (accessed 2026-11-25)
5. "Use WinGet to install and manage applications". Microsoft Learn. <https://learn.microsoft.com/en-us/windows/package-manager/winget/> (accessed 2026-11-25)
6. Same page as [3], the winget entry under the installation options.
7. Pro Git, "Git Configuration". <https://git-scm.com/book/en/v2/Customizing-Git-Git-Configuration> (accessed 2026-11-25)
8. "Accessing network applications with WSL". Microsoft Learn. <https://learn.microsoft.com/en-us/windows/wsl/networking> (accessed 2026-11-25)
