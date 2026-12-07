#!/bin/sh
# build.sh - Visual Basic (VB.NET) desktop: compile Program.vb with "dotnet build"
#
# WHAT: runs  dotnet build -c Release --disable-build-servers hello-desktop-vb.vbproj
#       and leaves the program in bin/Release/net10.0/hello-desktop-vb.dll.
# WHY:  "dotnet build" restores the project (Avalonia was downloaded by ./install.sh), then
#       the VB.NET compiler turns Program.vb into IL (Intermediate Language), which the
#       .NET runtime compiles to machine code when the program runs. The build also copies
#       Avalonia's .dll files and native libraries next to the program.
#       --disable-build-servers keeps MSBuild and compiler processes from staying in memory.
# HOW:  ./build.sh             (after ./install.sh; run again after editing)
#
# Platforms: macOS Intel (verified). Linux and Windows are documented and NOT verified
# for this implementation.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so the project file is found.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/fail, require_cmd.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# shellcheck source=dotnet-env.sh
. ./dotnet-env.sh

step "1/2 Check the tools"
explain "WHY: building needs the .NET SDK; ./install.sh checks for it."
require_cmd dotnet "The .NET SDK builds VB.NET projects."

step "2/2 Build (dotnet build -c Release)"
explain "WHY: restores the project, then compiles Program.vb to IL in a .dll file."
set -x
dotnet build -c Release --disable-build-servers hello-desktop-vb.vbproj
{ set +x; } 2>/dev/null

ok "Built bin/Release/net10.0/hello-desktop-vb.dll. Next: ./run.sh"
