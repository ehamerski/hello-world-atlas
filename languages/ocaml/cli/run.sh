#!/bin/sh
# run.sh - OCaml cli: run the Hello World program
#
# WHAT: runs build/hello, which prints exactly: Hello, World!
# WHY:  build/hello is the native program that build.sh made from hello.ml
#       with ocamlopt. It runs like any other command and exits when the
#       last phrase of hello.ml is done.
# HOW:  ./run.sh            run it for yourself
#       ./run.sh --verify   self-check used by scripts/verify-all.sh
#                           (for cli it is the same run; it exits by itself)
#
# Platforms: macOS Intel (verified on the development machine); macOS Apple
# Silicon, Linux and Windows (Git Bash / WSL) are documented but NOT verified.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/fail.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# OCAML_EXE: the program is build/hello.exe on Windows (see ocaml-env.sh).
# shellcheck source=ocaml-env.sh
. ./ocaml-env.sh

step "Run the program"
explain "WHY: build/hello is the native program that build.sh made from hello.ml."
[ -x "build/hello$OCAML_EXE" ] || fail "build/hello$OCAML_EXE was not found. Run ./build.sh first."
"./build/hello$OCAML_EXE"
