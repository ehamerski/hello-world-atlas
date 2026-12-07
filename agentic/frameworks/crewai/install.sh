#!/bin/sh
# install.sh - CrewAI crew: create a virtual environment with pinned packages
#
# WHAT: finds Python 3.12 (or 3.11), creates .venv here and installs the
#       packages in requirements.txt. It asks before it installs anything.
# WHY:  CrewAI requires Python >=3.10 and <3.14 (PyPI metadata), so the
#       newest system Python may be too new. A venv keeps the packages out
#       of your system Python.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine); macOS Apple
# Silicon, Linux and Windows (Git Bash / WSL) are documented but NOT verified.
# Source: https://pypi.org/project/crewai/ and
# https://docs.crewai.com/en/concepts/llms (the "crewai[anthropic]" extra)

set -eu
cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh

step "1/3 Find a supported Python (3.12 or 3.11)"
explain "WHY: CrewAI supports Python >=3.10 and <3.14; 3.12 and 3.11 are inside that range."
PY=""
for cand in python3.12 python3.11; do
    if has_cmd "$cand"; then PY=$cand; break; fi
done
[ -n "$PY" ] || fail "Python 3.12 or 3.11 was not found. Install one (for example: brew install python@3.12), then re-run."
ok "Using $PY: $("$PY" --version 2>&1)"

step "2/3 Create the virtual environment .venv"
explain "WHY: a venv holds the packages for this folder only."
if [ ! -x .venv/bin/python ]; then
    "$PY" -m venv .venv || fail "Could not create .venv"
fi
ok ".venv is ready"

step "3/3 Install the pinned packages"
explain "WHY: requirements.txt pins exact versions, so every run uses the same code."
if .venv/bin/python -m pip freeze 2>/dev/null | grep -q '^crewai=='; then
    ok "CrewAI is already installed"
    exit 0
fi
install_pkg "the packages in requirements.txt" \
    .venv/bin/python -m pip install -r requirements.txt \
    || exit 1
ok "Installed. Next: ANTHROPIC_API_KEY=... ./run.sh"
