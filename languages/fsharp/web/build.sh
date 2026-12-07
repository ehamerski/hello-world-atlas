#!/bin/sh
# build.sh - F# web: compile Program.fs into build/hello-web.dll
#
# WHAT: runs "dotnet build" on hello-web.fsproj. The F# compiler turns Program.fs
#       into CIL and the SDK writes hello-web.dll, with its runtime settings, into build/.
# WHY:  F# is compiled, not interpreted. The Web SDK adds ASP.NET Core, which comes
#       with the .NET SDK, so nothing is downloaded. build/ and obj/ are build
#       output (git ignores them).
# HOW:  ./build.sh         (after ./install.sh; run again after editing Program.fs)
#
# Platforms: macOS Intel (verified on the development machine). Linux and Windows
# are documented and NOT verified for this implementation.
# Source: https://learn.microsoft.com/dotnet/core/tools/dotnet-build

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/fail, require_cmd.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# The dotnet command and the telemetry settings.
# shellcheck source=dotnet-env.sh
. ./dotnet-env.sh

step "1/2 Check the SDK"
explain "WHY: building needs the .NET SDK; ./install.sh installs it."
require_cmd dotnet "The .NET SDK is needed to compile F#."

step "2/2 Compile Program.fs"
explain "WHY: dotnet build runs the F# compiler. -o build puts hello-web.dll in build/."
set -x
dotnet build hello-web.fsproj --configuration Debug --disable-build-servers -o build
{ set +x; } 2>/dev/null

ok "Build finished. Next: ./run.sh"
