# Smalltalk · cli: Hello, World!

> Part of [Hello World in many languages](../../../README.md) ·
> Language overview: [Smalltalk](../README.md)

## What this is

A command-line program that prints `Hello, World!` to standard output. It uses GNU Smalltalk (gst), the free Smalltalk implementation maintained by the GNU Project.

## Prerequisites

| Tool | Version used (macOS Intel) | Why it is needed |
|---|---|---|
| GNU Smalltalk (gst) | 3.2.5 | The Smalltalk interpreter that runs hello.st |

## Quick start

```sh
./install.sh   # check / install GNU Smalltalk (asks before installing)
./run.sh       # run it
```

## Scripts explained

| Script | What it does | Why it is needed |
|---|---|---|
| `install.sh` | Checks for the `gst` command; installs via Homebrew or APT if missing | The GNU Smalltalk interpreter is needed to run hello.st |
| `run.sh` | Runs `gst hello.st` (`--verify` does the same) | Interprets and executes the Smalltalk source |

## Folder structure

```text
cli/
├── README.md      this file
├── install.sh     checks / installs GNU Smalltalk
├── run.sh         runs the program
└── hello.st       the source code
```

Layout reference: [GNU Smalltalk manual](https://www.gnu.org/software/smalltalk/manual/) — a single `.st` file is a complete script.

## Step-by-step walkthrough

1. **`'Hello, World!' displayNl.`** — This single line does everything. In Smalltalk, every value is an object. `'Hello, World!'` is a String literal. `displayNl` is a message sent to the string object. It prints the string to standard output followed by a newline. The period (`.`) terminates the statement. Reference: [GNU Smalltalk manual](https://www.gnu.org/software/smalltalk/manual/).

2. **Comments** — In Smalltalk, double-quoted strings that are not assigned to a variable serve as comments. This is the traditional Smalltalk comment style, used since Smalltalk-80. Unlike most languages, Smalltalk does not have a special comment character; instead, an unassigned string expression is discarded. Reference: [Goldberg and Robson, Smalltalk-80](https://archive.org/details/smalltalk-80).

## Why this toolchain

GNU Smalltalk (gst) is the free implementation of the Smalltalk language, part of the GNU Project. It supports the standard Smalltalk dialect and can run scripts from the command line, making it suitable for cli programs. While commercial Smalltalk implementations (Pharo, VisualWorks, Dolphin) are more feature-rich, GNU Smalltalk is the most accessible option for learning and scripting. Reference: [GNU Smalltalk](https://www.gnu.org/software/smalltalk/).

## Platform notes

| Platform | Status | Notes |
|---|---|---|
| macOS Intel | ✅ verified (2026-11-06) | GNU Smalltalk 3.2.5, Homebrew `gnu-smalltalk` |
| macOS Apple Silicon | ⚠️ not verified | Homebrew `gnu-smalltalk` provides arm64 builds |
| Linux (Debian/Ubuntu) | ✅ verified in CI (2026-12-10) | GitHub Actions `ubuntu-latest` (Ubuntu 26.04, x86_64). Ubuntu 24.04 has no `gnu-smalltalk` package, so `install.sh` builds the official 3.2.5 source release (`gst-env.sh` pins the URL and SHA-256 digest) into `~/.local/gst-3.2.5`; the build tools come from apt (`sudo apt-get install -y build-essential`). Run `./install.sh`, then `./run.sh`. |
| Windows (Git Bash / WSL) | ✅ verified in CI (2026-12-10) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash. `install.sh` builds the same 3.2.5 source release in MSYS2's shell after installing `make`, `gcc` and the libraries with `pacman`; `gst-env.sh` adds the MSYS2 runtime folder to PATH. Run `./install.sh`, then `./run.sh`. |

## Expected output

```text
Hello, World!
```

## Sources

1. GNU Smalltalk manual. GNU Project. <https://www.gnu.org/software/smalltalk/manual/> (accessed 2026-11-06; archived copy: <https://web.archive.org/web/20250123115149/https://www.gnu.org/software/smalltalk/manual/>, accessed 2026-11-22)
2. GNU Smalltalk. GNU Project. <https://www.gnu.org/software/smalltalk/> (accessed 2026-11-06; archived copy: <https://web.archive.org/web/20261103070437/http://www.gnu.org/software/smalltalk/>, accessed 2026-11-22)
3. Goldberg, A. and Robson, D. Smalltalk-80: The Language and Its Implementation. Addison-Wesley, 1983. <https://archive.org/details/smalltalk-80> (accessed 2026-11-06)
4. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (accessed 2026-11-25)
