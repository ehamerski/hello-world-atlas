#!/bin/sh
# run.sh - Eiffel cli: run the Hello World program
#
# WHAT: runs build/hello, which prints exactly: Hello, World!
# WHY:  build/hello is the native program that build.sh made from hello.e with
#       gec. It runs like any other command and exits when main work is done.
# HOW:  ./run.sh            run it for yourself
#       ./run.sh --verify   self-check used by scripts/verify-all.sh
#                           (for cli it is the same run; it exits by itself)
#
# Platforms: macOS Intel (verified on the development machine). Linux x86_64 and
# Windows x86_64 (Git Bash) use the Gobo release archive (see install.sh).

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/fail.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# GOBO_EXE: the program is build/hello.exe on Windows (see eiffel-env.sh).
# shellcheck source=eiffel-env.sh
. ./eiffel-env.sh

step "Run the program"
explain "WHY: build/hello is the native program that build.sh made from hello.e."
[ -x "build/hello$GOBO_EXE" ] || fail "build/hello$GOBO_EXE was not found. Run ./build.sh first."
"./build/hello$GOBO_EXE"
