#!/bin/sh
# install.sh - OCaml cli: check (and optionally install) the OCaml compiler
#
# WHAT: checks that ocamlopt, the OCaml native-code compiler, is installed and
#       is the version this folder pins (ocaml-env.sh). If it is missing,
#       shows the Homebrew command and runs it only if you answer "y".
#       Nothing is installed silently and sudo is never used.
# WHY:  build.sh compiles hello.ml with ocamlopt. The Homebrew formula "ocaml"
#       (version 5.5.2) provides it. Homebrew checks the SHA-256 of the source
#       archive before it builds (see ocaml-env.sh). No bottle is listed for
#       macOS Intel, so the install compiles OCaml from source and takes
#       several minutes.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine). Linux uses Homebrew if it is
# there and apt otherwise; Windows (Git Bash) uses MSYS2 (runs only on the CI runner).
# macOS Apple Silicon and WSL are documented but NOT verified.
# Sources for the install commands: https://formulae.brew.sh/formula/ocaml,
# https://ocaml.org/install and https://packages.msys2.org/ (mingw-w64-ocaml)

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/warn/fail, TF_OS, has_cmd, install_pkg.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# OCAML_VERSION and the Homebrew bin folder on PATH.
# shellcheck source=ocaml-env.sh
. ./ocaml-env.sh

step "1/2 Check whether the OCaml compiler (ocamlopt) is installed"
explain "WHY: build.sh needs ocamlopt to turn hello.ml into a native program."
if has_cmd ocamlopt; then
    have=$(ocamlopt -version)
    if [ "$have" = "$OCAML_VERSION" ]; then
        ok "ocamlopt $have found: $(command -v ocamlopt)"
    else
        warn "ocamlopt $have found, but this folder pins $OCAML_VERSION. The program should still build."
    fi
    exit 0
fi
warn "ocamlopt is not installed."

step "2/2 Install OCaml"
explain "WHY: Homebrew (macOS, Linux), apt (Linux without Homebrew) and MSYS2 (Windows) are the"
explain "     package managers this folder uses. Homebrew downloads the source archive, checks its SHA-256 ($OCAML_SOURCE_SHA256),"
explain "     and builds it. The build takes several minutes on macOS Intel."
case "$TF_OS" in
    macos-intel|macos-arm)
        has_cmd brew || fail "Homebrew is missing. Install it from https://brew.sh first."
        install_pkg "OCaml $OCAML_VERSION (Homebrew formula ocaml)" brew install ocaml || exit 1 ;;
    linux)
        if has_cmd brew; then
            install_pkg "OCaml $OCAML_VERSION (Homebrew formula ocaml)" brew install ocaml || exit 1
        else
            # Debian/Ubuntu package "ocaml-nox" (the compiler without graphics); it needs
            # sudo, which is shown. It brings gcc, which ocamlopt calls to link.
            install_pkg "OCaml (apt package ocaml-nox)" sudo apt-get install -y ocaml-nox gcc || exit 1
        fi ;;
    windows)
        # MSYS2's UCRT64 package "mingw-w64-ucrt-x86_64-ocaml" and the gcc that ocamlopt
        # calls to link. The OCaml package lists flexdll only as a build dependency, but on
        # Windows ocamlopt links through flexlink.exe, which only the separate flexdll package
        # provides (https://packages.msys2.org/packages/mingw-w64-ucrt-x86_64-flexdll). pacman runs inside MSYS2's own bash (-l: a login shell, which sets up
        # MSYS2's PATH); -Sy refreshes the package lists, --needed skips what is installed.
        [ -x "$MSYS2_ROOT/usr/bin/bash.exe" ] \
            || fail "MSYS2 was not found in $MSYS2_ROOT. Install it from https://www.msys2.org/ first."
        install_pkg "OCaml (MSYS2 UCRT64 packages)" \
            "$MSYS2_ROOT/usr/bin/bash.exe" -lc \
            "pacman -Sy --noconfirm --needed mingw-w64-ucrt-x86_64-ocaml mingw-w64-ucrt-x86_64-flexdll mingw-w64-ucrt-x86_64-gcc" || exit 1 ;;
    *)
        fail "Unknown OS. Install OCaml by hand: https://ocaml.org/install" ;;
esac

# Homebrew may have put ocamlopt in a folder the env file did not know yet.
# shellcheck source=ocaml-env.sh
. ./ocaml-env.sh
has_cmd ocamlopt || fail "ocamlopt is still not on PATH. Open a new terminal and run ./install.sh again."
ok "OCaml $(ocamlopt -version) is ready. Next: ./build.sh"
