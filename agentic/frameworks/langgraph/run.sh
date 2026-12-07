#!/bin/sh
# run.sh - LangGraph example: an agent creates a Hello World folder
#
# WHAT: runs agent.py, a LangGraph graph that asks a Claude model for a
#       Python cli Hello World (run.sh + README.md), writes it into a
#       scratch folder and proves it with `sh run.sh --verify`.
# WHY:  the key is read only from the environment variable
#       ANTHROPIC_API_KEY. It is never printed or stored. Without it, the
#       model cannot be called, so this script stops with exit code 2.
# HOW:  ANTHROPIC_API_KEY=... ./run.sh
#       ./run.sh --verify   same run; exits 0 only if the generated folder
#                           printed exactly "Hello, World!"
#
# Exit codes: 0 verified, 1 the agent failed, 2 not run (no key).
# A call to the model uses your Anthropic account and may cost money.

set -eu
cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh

step "1/2 Check the API key"
explain "WHY: the model is called over the network and needs your key."
if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
    warn "not run: ANTHROPIC_API_KEY is not set"
    explain "Set it in your shell (never in a file in this repo), then run again."
    exit 2
fi
ok "ANTHROPIC_API_KEY is set (its value is not shown)"

step "2/2 Run the agent"
explain "WHY: the graph generates, writes and verifies; it retries up to 2 times."
[ -x .venv/bin/python ] || fail "No .venv found. Run ./install.sh first."
.venv/bin/python agent.py
