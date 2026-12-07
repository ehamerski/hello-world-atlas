#!/bin/sh
# run.sh - F# web: start the web server
#
# WHAT: runs build/hello-web.dll, a web server on http://localhost:$PORT
#       (default 8080) that answers GET / with: <p>Hello, World!</p>
# WHY:  "dotnet build/hello-web.dll" starts the .NET runtime, which runs the CIL
#       that build.sh made. The program starts Kestrel, ASP.NET Core's built-in
#       web server, so there is no separate server to install.
# HOW:  ./run.sh            serve until you press Ctrl+C
#       PORT=9000 ./run.sh  use another port
#       ./run.sh --verify   self-check used by scripts/verify-all.sh: start the
#                           server, fetch the page once with curl, stop it
#
# Platforms: macOS Intel (verified on the development machine). Linux and Windows
# are documented and NOT verified for this implementation.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/fail, require_cmd, is_verify, wait_for_http.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# The dotnet command and the telemetry settings.
# shellcheck source=dotnet-env.sh
. ./dotnet-env.sh

require_cmd dotnet "The .NET runtime runs this program. (run ./install.sh first)"
[ -f build/hello-web.dll ] || fail "build/hello-web.dll was not found. Run ./build.sh first."

# Program.fs reads PORT too, so the export makes the server and this script agree.
PORT=${PORT:-8080}
export PORT

step "Start the web server on http://localhost:$PORT"
explain "WHY: Kestrel listens on 127.0.0.1 (this computer only)."
if is_verify "$@"; then
    # Start in the background, call it once with curl, then stop it.
    # `trap` makes sure the server is stopped even if the check fails.
    dotnet build/hello-web.dll &
    SERVER_PID=$!
    trap 'kill "$SERVER_PID" 2>/dev/null || true' EXIT INT TERM
    # The runtime needs about a second to start; 30 s is plenty.
    wait_for_http "http://localhost:$PORT/" 30
else
    explain "Open http://localhost:$PORT/ in your browser. Stop with Ctrl+C."
    # `exec` replaces this script with the server, so Ctrl+C stops it directly.
    exec dotnet build/hello-web.dll
fi
