# shellcheck shell=sh
# typescript-env.sh - TypeScript cli: which Node.js and which TypeScript, shared by
#                     install.sh, build.sh and run.sh (sourced, not run: it only
#                     sets variables and PATH)
#
# WHAT: sets TS_NODE_MIN_MAJOR (the oldest Node.js major version this example
#       accepts) and, when "node" is not on PATH, puts the folder of an installed
#       Node.js first on PATH: Homebrew's folders, then the newest version that
#       nvm installed in $NVM_DIR (default ~/.nvm).
# WHY:  the scripts must find Node.js and npm even in a shell that has a short
#       PATH, for example "env -i HOME=$HOME PATH=/usr/bin:/bin ./run.sh".
#       The TypeScript compiler itself is not found through PATH: it is a
#       package that npm installs into node_modules/ (versions are pinned in
#       package.json and package-lock.json, which also records a SHA-512 integrity
#       value for every package).
#
# On Linux (x86_64) and Windows (x86_64), install.sh can download the official Node.js
# archive into ~/.local/node-v$TS_NODE_VERSION-<platform> when your Node.js is missing or
# older than TS_NODE_MIN_MAJOR (a Windows machine often has an older Node.js already on
# PATH). The scripts then put that folder first on PATH. On macOS, install.sh uses
# Homebrew. This file is the same in ../web, so
# each folder stays independent.

# shellcheck disable=SC2034  # used by install.sh
TS_NODE_MIN_MAJOR=24
# The Node.js release that install.sh downloads on Linux and Windows. Its SHA-256 digests
# are in https://nodejs.org/dist/v24.23.0/SHASUMS256.txt (read on 2026-12-08).
TS_NODE_VERSION=24.23.0
TS_NODE_ARCHIVE=
TS_NODE_SHA256=
TS_NODE_DIR=
case "$TF_OS-$(uname -m)" in
    linux-x86_64)
        TS_NODE_ARCHIVE=node-v$TS_NODE_VERSION-linux-x64.tar.xz
        TS_NODE_SHA256=2fc22187ff0f84142061112bb34fa8e1f5161172f0735b8aa98ba45917fa2369
        TS_NODE_DIR=$HOME/.local/node-v$TS_NODE_VERSION-linux-x64/bin ;;
    windows-*)
        # The Windows zip keeps node.exe and npm in the top folder, not in bin/.
        TS_NODE_ARCHIVE=node-v$TS_NODE_VERSION-win-x64.zip
        TS_NODE_SHA256=7f8cb5585b380e593928948c25f94dedea987f5f5a8d51fbbf3b2a1511cc8772
        TS_NODE_DIR=$HOME/.local/node-v$TS_NODE_VERSION-win-x64 ;;
esac
# A Node.js that install.sh downloaded goes first, so it wins over an older one on PATH.
if [ -n "$TS_NODE_DIR" ] && [ -d "$TS_NODE_DIR" ]; then
    PATH=$TS_NODE_DIR:$PATH
fi
if ! command -v node >/dev/null 2>&1; then
    for ts_dir in /opt/homebrew/bin /usr/local/bin; do
        if [ -x "$ts_dir/node" ]; then PATH=$ts_dir:$PATH; break; fi
    done
fi
if ! command -v node >/dev/null 2>&1; then
    ts_nvm=${NVM_DIR:-$HOME/.nvm}/versions/node
    if [ -d "$ts_nvm" ]; then
        # Newest version first: sort numerically on major, minor and patch.
        ts_ver=$(ls -1 "$ts_nvm" | sed 's/^v//' | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1)
        if [ -n "$ts_ver" ] && [ -x "$ts_nvm/v$ts_ver/bin/node" ]; then
            PATH=$ts_nvm/v$ts_ver/bin:$PATH
        fi
    fi
fi
export PATH
