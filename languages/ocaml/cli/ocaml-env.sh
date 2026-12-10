# shellcheck shell=sh
# ocaml-env.sh - OCaml cli: which OCaml version and where it is, shared by
#                install.sh, build.sh and run.sh
#                (sourced, not run: it only sets variables)
#
# WHAT: sets OCAML_VERSION, OCAML_SOURCE_URL and OCAML_SOURCE_SHA256, and
#       puts the Homebrew bin folder first on PATH when it exists.
# WHY:  the scripts must find ocamlopt without your shell setup. Homebrew
#       installs it in <prefix>/bin (and brew itself lives there): /usr/local on macOS Intel, /opt/homebrew
#       on macOS Apple Silicon, /home/linuxbrew/.linuxbrew on Linux.
#
# OCAML_VERSION is the version of the Homebrew formula "ocaml" used here.
# OCAML_SOURCE_SHA256 is the SHA-256 digest of the source archive at
# OCAML_SOURCE_URL, as the formula lists it (version 5.5.2, checked on
# 2026-11-11). Homebrew verifies this digest before it builds. No Homebrew
# bottle is listed for macOS Intel, so Homebrew builds OCaml from that archive.
# The license is LGPL-2.1-only with the OCaml linking exception.
# Source: https://formulae.brew.sh/formula/ocaml

# shellcheck disable=SC2034  # these variables are used by install.sh
OCAML_VERSION=5.5.2
OCAML_SOURCE_URL=https://caml.inria.fr/pub/distrib/ocaml-5.5/ocaml-5.5.2.tar.xz
OCAML_SOURCE_SHA256=5503e1baad8b625da35f1fe71d47558014fa36253ae5f1a22cc3a18fab041e0d
for tf_brew_bin in /usr/local/bin /opt/homebrew/bin /home/linuxbrew/.linuxbrew/bin; do
    if [ -x "$tf_brew_bin/ocamlopt" ] || [ -x "$tf_brew_bin/brew" ]; then
        PATH=$tf_brew_bin:$PATH
        export PATH
        break
    fi
done
# Windows: install.sh installs OCaml from MSYS2 (pre-installed on GitHub's Windows images in
# C:\msys64; https://www.msys2.org/). Its UCRT64 packages put ocamlopt and the gcc that it
# calls in C:\msys64\ucrt64\bin, which is not on PATH, so it goes first here. The package
# "mingw-w64-ucrt-x86_64-ocaml" carries OCaml 5.4.1 (https://packages.msys2.org/), not the
# 5.5.2 that Homebrew builds.
OCAML_EXE=
if [ "${TF_OS:-}" = windows ]; then
    OCAML_EXE=.exe
    MSYS2_ROOT=${MSYS2_ROOT:-/c/msys64}
    PATH=$MSYS2_ROOT/ucrt64/bin:$PATH
    # The MSYS2 package bakes the standard library folder into ocamlopt.exe as
    # "/ucrt64/lib/ocaml", a path only MSYS2's own tools understand. A native
    # Windows program reads it as \ucrt64\lib\ocaml on the current drive, finds
    # no stdlib.cmi and stops with "Unbound module Stdlib". OCAMLLIB names the
    # standard library folder explicitly; without it the folder given when
    # OCaml was built is used (https://ocaml.org/manual/5.4/runtime.html, "OCAMLLIB").
    # cygpath -m gives the C:/msys64/... form that the compiler can open.
    OCAMLLIB=$(cygpath -m "$MSYS2_ROOT/ucrt64/lib/ocaml")
    export MSYS2_ROOT PATH OCAMLLIB
fi
