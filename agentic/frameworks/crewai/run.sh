#!/bin/sh
# run.sh - CrewAI crew: build and prove one Hello World folder
#
# WHAT: runs agent.py. A crew of two agents writes a Python cli Hello World
#       into a scratch folder, then runs `sh run.sh --verify` there. The
#       script ends by running that check itself and exits 0 only if the
#       output is exactly: Hello, World!
# WHY:  the model call needs a key. The key is read from the environment
#       only; this script never prints, logs or writes it.
# HOW:  ANTHROPIC_API_KEY=... ./run.sh
#       ./run.sh --verify   same run (the crew is already self-checking).
#       Exit codes: 0 proved, 1 check failed, 2 not run (no key).
#
# Platforms: macOS Intel (the model call itself was not run here: no key);
# Linux and Windows (Git Bash / WSL) are NOT verified.

set -eu
cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh

step "1/3 Check the API key"
explain "WHY: the crew calls a hosted model, which needs ANTHROPIC_API_KEY."
if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
    echo "not run: ANTHROPIC_API_KEY is not set"
    exit 2
fi
ok "ANTHROPIC_API_KEY is set (its value is never shown)"

step "2/3 Check the virtual environment"
explain "WHY: CrewAI and its pinned dependencies live in .venv (see install.sh)."
[ -x .venv/bin/python ] || fail ".venv is missing (run ./install.sh first)"

step "3/3 Run the crew"
explain "WHY: agent.py runs the crew, then checks its work independently."
exec .venv/bin/python agent.py
