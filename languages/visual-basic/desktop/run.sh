#!/bin/sh
# run.sh - Visual Basic (VB.NET) desktop: open the Hello World window
#
# WHAT: runs  dotnet bin/Release/net10.0/hello-desktop-vb.dll, which opens a window
#       titled "Hello, World!" that shows the text Hello, World!
# WHY:  the .dll made by ./build.sh holds IL; "dotnet <file>.dll" starts the .NET runtime,
#       which runs it. Avalonia's native libraries (Skia, HarfBuzz and, on macOS,
#       libAvaloniaNative) are in bin/Release/net10.0/runtimes/<platform>/native/.
# HOW:  ./run.sh            open the window (close it to end the program)
#       ./run.sh --verify   self-check used by scripts/verify-all.sh: the app prints
#                           "Hello, World!" once the window is shown and closes itself
#                           after about 2 seconds
#
# Platforms: macOS Intel (verified). Linux and Windows are documented and NOT verified
# for this implementation.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so bin/ is found from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/fail, require_cmd, is_verify.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# shellcheck source=dotnet-env.sh
. ./dotnet-env.sh

require_cmd dotnet "The .NET runtime runs the compiled program. (run ./install.sh first)"
DLL=bin/Release/net10.0/hello-desktop-vb.dll
[ -f "$DLL" ] || fail "$DLL is missing. Run ./build.sh first."

step "Open the Hello World window"
explain "WHY: the .NET runtime runs the program; Avalonia opens the window and draws the text."
if is_verify "$@"; then
    explain "Self-check: the app prints the text and closes after ~2 seconds."
    TF_VERIFY=1 dotnet "$DLL"
else
    explain "Close the window to end the program."
    dotnet "$DLL"
fi
