#!/bin/sh
# install.sh - TypeScript cli: check Node.js and npm, then install the TypeScript compiler
#
# WHAT: 1. checks that Node.js 24 or newer and npm are installed (and shows
#          how to get them if not);
#       2. installs the TypeScript compiler (tsc) and the Node.js type
#          declarations into node_modules/ with "npm ci", which uses the exact
#          versions and SHA-512 integrity values in package-lock.json. This step downloads
#          packages from the npm registry, so it asks first.
# WHY:  tsc is a package, not part of Node.js. npm puts it in this folder's
#       node_modules/, so this example uses its own copy and version, the same
#       idea as Python's .venv in ../../python/web. The compiler checks the
#       types and writes the JavaScript that Node.js runs.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine). On Linux x86_64 and
# Windows x86_64 (Git Bash) install.sh downloads the official Node.js archive when no
# Node.js 24+ is found (Linux tested in an Ubuntu container; Windows runs only on the CI
# runner). macOS Apple Silicon and WSL are documented but NOT verified.
# Sources for the install commands:
#   https://nodejs.org/en/download
#   https://nodejs.org/dist/v24.23.0/SHASUMS256.txt   (archive names and SHA-256 digests)
#   https://formulae.brew.sh/formula/node
#   https://docs.npmjs.com/cli/commands/npm-ci
#   https://www.typescriptlang.org/download/

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so node_modules/ is created here.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/fail, TF_OS, has_cmd, install_pkg.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# TS_NODE_MIN_MAJOR, TS_NODE_* (the downloadable Node.js archive), and PATH so that node and npm are found (see typescript-env.sh).
# shellcheck source=typescript-env.sh
. ./typescript-env.sh

# node_ok succeeds if "node" is on PATH and its major version is high enough.
# process.versions.node is for example "26.8.2"; parseInt keeps the 26.
node_ok() {
    has_cmd node || return 1
    node -e "process.exit(parseInt(process.versions.node) >= $TS_NODE_MIN_MAJOR ? 0 : 1)"
}

# install_node_archive - download the official Node.js archive (.tar.xz on Linux, .zip on
# Windows), check its SHA-256 digest, and unpack it into ~/.local (no sudo).
install_node_archive() {
    node_cache=${XDG_CACHE_HOME:-$HOME/.cache}/hello-world-node
    node_url=https://nodejs.org/dist/v$TS_NODE_VERSION/$TS_NODE_ARCHIVE
    node_plat=linux-x64
    [ "$TF_OS" = windows ] && node_plat=win-x64
    node_dest=$HOME/.local/node-v$TS_NODE_VERSION-$node_plat
    explain "To install Node.js $TS_NODE_VERSION (official archive), the steps are:"
    explain "    curl -fL -o $node_cache/$TS_NODE_ARCHIVE $node_url"
    explain "    check its SHA-256 digest, then unpack it into $node_dest"
    confirm "Run them now?" \
        || { warn "Skipped. Install Node.js $TS_NODE_MIN_MAJOR+ yourself, then re-run this script."; exit 1; }
    has_cmd curl || fail "curl is missing. Install curl, then run ./install.sh again."
    # Git Bash ships sha256sum but not shasum; macOS ships shasum but not sha256sum.
    if has_cmd sha256sum; then node_sum="sha256sum -c -"; else node_sum="shasum -a 256 -c -"; fi
    mkdir -p "$node_cache"
    [ -f "$node_cache/$TS_NODE_ARCHIVE" ] || curl -fL -o "$node_cache/$TS_NODE_ARCHIVE" "$node_url"
    # The digest proves the file is exactly the archive that the Node.js project published.
    echo "$TS_NODE_SHA256  $node_cache/$TS_NODE_ARCHIVE" | $node_sum \
        || fail "Checksum mismatch: delete $node_cache/$TS_NODE_ARCHIVE and retry."
    # Unpack beside the final folder first, so an interrupted run leaves no half-installed Node.js.
    node_tmp=$node_dest.tmp.$$
    mkdir -p "$node_tmp"
    case "$TS_NODE_ARCHIVE" in
        *.zip)
            # Git for Windows has neither unzip nor a tar that reads zip files, but
            # PowerShell is always there. cygpath -w gives it Windows-style paths.
            # The zip holds one top folder (node-v24.23.0-win-x64/): unpack into a
            # scratch folder and move that folder's content up.
            powershell -NoProfile -Command \
                "Expand-Archive -LiteralPath '$(cygpath -w "$node_cache/$TS_NODE_ARCHIVE")' -DestinationPath '$(cygpath -w "$node_tmp.x")'" \
                || { rm -rf "$node_tmp" "$node_tmp.x"; fail "Unpacking failed. See the messages above."; }
            mv "$node_tmp.x"/*/* "$node_tmp"/ \
                || { rm -rf "$node_tmp" "$node_tmp.x"; fail "Unpacking failed. See the messages above."; }
            rm -rf "$node_tmp.x" ;;
        *)
            # --strip-components=1 drops the top folder of the tarball.
            tar -xJf "$node_cache/$TS_NODE_ARCHIVE" -C "$node_tmp" --strip-components=1 \
                || { rm -rf "$node_tmp"; fail "Unpacking failed. See the messages above."; } ;;
    esac
    rm -rf "$node_dest"
    mv "$node_tmp" "$node_dest"
}

step "1/2 Check whether Node.js $TS_NODE_MIN_MAJOR+ and npm are installed"
explain "WHY: Node.js runs the compiled program; npm downloads the TypeScript compiler."
if node_ok && has_cmd npm; then
    ok "Node.js found: $(node --version), npm $(npm --version)"
else
    warn "Node.js $TS_NODE_MIN_MAJOR or newer with npm was not found."
    case "$TF_OS" in
        macos-intel|macos-arm)
            # Homebrew (https://brew.sh). nodejs.org also offers nvm and an
            # official installer: https://nodejs.org/en/download
            has_cmd brew || fail "Homebrew is missing. Install it from https://brew.sh first."
            install_pkg "Node.js" brew install node || exit 1 ;;
        linux|windows)
            # Debian/Ubuntu's own nodejs package is often an old version, and a Windows
            # machine often has one too, so use the official archive from nodejs.org.
            [ -n "$TS_NODE_ARCHIVE" ] \
                || fail "No Node.js archive is pinned for this system. Install Node.js $TS_NODE_MIN_MAJOR+ from https://nodejs.org/en/download"
            install_node_archive ;;
        *)
            fail "Unknown OS. Install Node.js by hand: https://nodejs.org/en/download" ;;
    esac
    # A folder that is new to PATH (Homebrew, or the downloaded Node.js): read the env file again.
    # shellcheck source=typescript-env.sh
    . ./typescript-env.sh
    node_ok && has_cmd npm || fail "Node.js is still missing or too old. Open a new terminal and retry."
fi

step "2/2 Install the TypeScript compiler into node_modules/"
explain "WHY: 'npm ci' installs exactly the versions in package-lock.json, which"
explain "     also records a SHA-512 integrity value for each package,"
explain "     so every student runs the same compiler."
if [ -x node_modules/.bin/tsc ]; then
    ok "TypeScript found: $(node_modules/.bin/tsc --version)"
else
    install_pkg "TypeScript and @types/node (from the npm registry)" npm ci --no-fund --no-audit || exit 1
fi

ok "Ready. Next: ./build.sh"
