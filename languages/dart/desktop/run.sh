#!/bin/sh
# run.sh - Flutter desktop app: open the Hello World window.
#
# WHAT: ./run.sh            starts the compiled app; close the window to end it.
#       ./run.sh --verify   self-check for scripts/verify-all.sh: sets TF_VERIFY=1,
#                           so the app prints "Hello, World!" and closes itself
#                           after about 2 seconds. Builds first if the app is missing.
# WHY:  a macOS .app is a folder; the program inside it is
#       Contents/MacOS/<name>. Running that file directly (instead of `open`)
#       keeps the app's standard output in this terminal, which --verify needs.
# HOW:  ./run.sh            or  ./run.sh --verify
#
# Platforms: macOS Intel is verified on the dev machine. Other platforms are
# NOT verified: see README.md, Platform notes.

set -eu

# Go to this script's folder, so the relative paths below work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step, explain, ok, fail, require_cmd, is_verify.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# shellcheck source=./flutter-env.sh
. ./flutter-env.sh

APP_BIN="build/macos/Build/Products/Debug/$APP_NAME.app/Contents/MacOS/$APP_NAME"

step "Build the app if it is missing"
explain "WHY: the window is opened from the compiled app; build.sh creates it."
[ -x "$APP_BIN" ] || ./build.sh

step "Open the Hello World window"
if is_verify "$@"; then
    explain "Self-check: the app prints the text and closes after ~2 seconds."
    TF_VERIFY=1 "$APP_BIN"
else
    explain "Close the window to end the program."
    "$APP_BIN"
fi
