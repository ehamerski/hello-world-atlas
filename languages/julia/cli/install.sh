#!/bin/sh
# install.sh - Julia cli: check (and optionally install) Julia 1.13.4
#
# WHAT: checks that the Julia interpreter (julia) is in $JULIA_PREFIX (see julia-env.sh).
#       If it is missing, offers to download the official tarball from the Julia project,
#       check its SHA-256 digest, and unpack it into $JULIA_PREFIX. Nothing is installed
#       without your "y", and sudo is never used.
# WHY:  hello.jl needs the Julia interpreter. The tarball holds a complete Julia and
#       needs no installer, so it goes into a folder in your home directory.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine). Linux x86_64 and Windows
# x86_64 (Git Bash) archives are pinned too (tested in an Ubuntu container; Windows runs only
# on the CI runner). macOS Apple Silicon and WSL are documented and NOT verified.
# Source: https://julialang.org/downloads/manual-downloads/ (URL and digest in julia-env.sh).
# The Julia project publishes a SHA-256 digest and a GPG signature for each tarball. This
# script checks the digest; README.md shows the signature check.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/warn/fail, TF_OS, has_cmd, confirm.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# JULIA_VERSION, JULIA_URL, JULIA_SHA256, JULIA_PREFIX, JULIA.
# shellcheck source=julia-env.sh
. ./julia-env.sh

# install_julia_archive - download the archive, check its digest, unpack it into
# $JULIA_PREFIX (no sudo). macOS and Linux get a .tar.gz; Windows gets a .zip.
install_julia_archive() {
    julia_cache=${XDG_CACHE_HOME:-$HOME/.cache}/hello-world-julia
    explain "Download $JULIA_ARCHIVE (about 150-275 MB) from julialang-s3.julialang.org into"
    explain "$julia_cache, check its SHA-256 digest, and unpack it into $JULIA_PREFIX."
    confirm "Install Julia $JULIA_VERSION now?" \
        || { warn "Skipped. Run ./install.sh again when you are ready."; exit 1; }

    has_cmd curl || fail "curl is missing. Install curl, then run ./install.sh again."
    # Git Bash ships sha256sum but not shasum; macOS ships shasum but not sha256sum.
    if has_cmd sha256sum; then julia_sum="sha256sum -c -"; else julia_sum="shasum -a 256 -c -"; fi
    mkdir -p "$julia_cache"
    [ -f "$julia_cache/$JULIA_ARCHIVE" ] || curl -fL -o "$julia_cache/$JULIA_ARCHIVE" "$JULIA_URL"
    # The digest proves the file is exactly the archive that the Julia project published.
    echo "$JULIA_SHA256  $julia_cache/$JULIA_ARCHIVE" | $julia_sum \
        || fail "Checksum mismatch: delete $julia_cache/$JULIA_ARCHIVE and retry."

    # Unpack beside the final folder first, so an interrupted run leaves no half-installed Julia.
    julia_tmp=$JULIA_PREFIX.tmp.$$
    mkdir -p "$julia_tmp"
    case "$JULIA_ARCHIVE" in
        *.zip)
            # Git for Windows has neither unzip nor a tar that reads zip files, but
            # PowerShell is always there. cygpath -w gives it Windows-style paths.
            # The zip holds one top folder (julia-1.13.4/): unpack into a scratch
            # folder and move that folder's content up.
            powershell -NoProfile -Command \
                "Expand-Archive -LiteralPath '$(cygpath -w "$julia_cache/$JULIA_ARCHIVE")' -DestinationPath '$(cygpath -w "$julia_tmp.x")'" \
                || { rm -rf "$julia_tmp" "$julia_tmp.x"; fail "Unpacking failed. See the messages above."; }
            mv "$julia_tmp.x"/*/* "$julia_tmp"/ \
                || { rm -rf "$julia_tmp" "$julia_tmp.x"; fail "Unpacking failed. See the messages above."; }
            rm -rf "$julia_tmp.x" ;;
        *)
            # --strip-components=1 drops the top folder of the tarball (julia-1.13.4/).
            tar -xzf "$julia_cache/$JULIA_ARCHIVE" -C "$julia_tmp" --strip-components=1 \
                || { rm -rf "$julia_tmp"; fail "Unpacking failed. See the messages above."; } ;;
    esac
    rm -rf "$JULIA_PREFIX"
    mv "$julia_tmp" "$JULIA_PREFIX"
}

step "1/2 Check whether Julia is installed"
explain "WHY: julia reads and runs hello.jl; without it the program cannot run."
if [ -x "$JULIA" ]; then
    ok "Julia found: $("$JULIA" --version 2>&1 | head -n 1) ($JULIA)"
    exit 0
fi
warn "Julia is not installed at $JULIA."

step "2/2 Install Julia $JULIA_VERSION"
explain "WHY: the official archive is a complete Julia that needs no installer and no sudo."
if [ -n "$JULIA_URL" ]; then
    install_julia_archive
else
    explain "julia-env.sh pins archives for macOS Intel, Linux x86_64 and Windows x86_64 only."
    explain "Download the archive for your system from https://julialang.org/downloads/manual-downloads/,"
    explain "add a case for it in julia-env.sh, and run ./install.sh again."
    fail "This platform is not verified for this implementation."
fi

[ -x "$JULIA" ] || fail "'$JULIA' was not installed. See the messages above."
ok "Julia $JULIA_VERSION is ready in $JULIA_PREFIX. Next: ./run.sh"
