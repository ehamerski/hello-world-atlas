#!/bin/sh
# install.sh - LangGraph example: create a Python virtual environment
#
# WHAT: creates .venv here with Python 3.12 (or 3.11) and installs the
#       pinned packages from requirements.txt. Each install command is shown
#       and runs only if you answer "y".
# WHY:  the example needs langgraph and langchain-anthropic. A virtual
#       environment keeps them out of your system Python. Python 3.11 or
#       newer is required by langchain-anthropic 1.7.12 (Requires-Python
#       >=3.11,<4.0); langgraph 1.2.24 needs >=3.10 (pypi.org, read
#       2026-11-24). The newest Python on your machine may be too new for
#       the dependencies of these packages, so this script picks 3.12 or
#       3.11 on purpose; only 3.12 was tested.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (tested); other systems are documented but NOT
# verified.
# Sources: https://pypi.org/project/langgraph/
#          https://pypi.org/project/langchain-anthropic/
#          https://docs.python.org/3/library/venv.html

set -eu
cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh

step "1/3 Find Python 3.12 or 3.11"
explain "WHY: the pinned packages were installed and tested with Python 3.12."
PY=""
for tf_cand in "${PYTHON:-}" python3.12 python3.11; do
    [ -n "$tf_cand" ] && has_cmd "$tf_cand" && { PY=$tf_cand; break; }
done
if [ -z "$PY" ]; then
    warn "Neither python3.12 nor python3.11 is on PATH."
    case "$TF_OS" in
        macos-*)
            has_cmd brew || fail "Homebrew is missing. Install it from https://brew.sh first."
            install_pkg "Python 3.12" brew install python@3.12 || exit 1 ;;
        linux)
            install_pkg "Python 3.12" sudo apt-get install -y python3.12 python3.12-venv || exit 1 ;;
        *)
            fail "Install Python 3.12 from https://www.python.org/downloads/ and retry." ;;
    esac
    PY=python3.12
fi
ok "Using $PY: $("$PY" --version 2>&1)"

step "2/3 Create the virtual environment (.venv)"
explain "WHY: packages go into this folder only; delete .venv to undo."
if [ -x .venv/bin/python ]; then
    ok ".venv already exists"
else
    install_pkg "the virtual environment" "$PY" -m venv .venv || exit 1
fi

step "3/3 Install the pinned packages"
explain "WHY: requirements.txt fixes the versions this example was tested with."
if .venv/bin/python -c 'import langgraph, langchain_anthropic' 2>/dev/null; then
    ok "Packages already installed"
else
    install_pkg "the packages" .venv/bin/python -m pip install -r requirements.txt || exit 1
fi
ok "Ready. Next: ANTHROPIC_API_KEY=... ./run.sh"
