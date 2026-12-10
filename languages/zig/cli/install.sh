#!/bin/sh
# install.sh - Zig cli: check (and optionally install) Zig 0.17.0
#
# WHAT: checks that the Zig compiler (zig) is in $ZIG_PREFIX (see zig-env.sh). If it is
#       missing, offers to download the official tarball from the Zig project, check its
#       SHA-256 digest, and unpack it into $ZIG_PREFIX. Nothing is installed without your
#       "y", and sudo is never used.
# WHY:  hello.zig needs the Zig compiler. The tarball holds the compiler and its standard
#       library and needs no installer, so it goes into a folder in your home directory.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine). Linux x86_64 and Windows
# x86_64 (Git Bash) archives are pinned too (tested in an Ubuntu container; Windows runs only
# on the CI runner). macOS Apple Silicon and WSL are documented and NOT verified.
# Source: https://ziglang.org/download/ and https://ziglang.org/download/index.json (URL and
# digest in zig-env.sh). The Zig project lists a minisign signature for each tarball. This
# script checks the SHA-256 digest only.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/warn/fail, TF_OS, has_cmd, confirm.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# ZIG_VERSION, ZIG_URL, ZIG_SHA256, ZIG_PREFIX, ZIG.
# shellcheck source=zig-env.sh
. ./zig-env.sh

# install_zig_archive - download the archive, check its digest, unpack it into
# $ZIG_PREFIX (no sudo). macOS and Linux get a .tar.xz; Windows gets a .zip.
install_zig_archive() {
    zig_cache=${XDG_CACHE_HOME:-$HOME/.cache}/hello-world-zig
    explain "Download $ZIG_ARCHIVE (about 60-100 MB) from ziglang.org into $zig_cache,"
    explain "check its SHA-256 digest, and unpack it into $ZIG_PREFIX."
    confirm "Install Zig $ZIG_VERSION now?" \
        || { warn "Skipped. Run ./install.sh again when you are ready."; exit 1; }

    has_cmd curl || fail "curl is missing. Install curl, then run ./install.sh again."
    # Git Bash ships sha256sum but not shasum; macOS ships shasum but not sha256sum.
    if has_cmd sha256sum; then zig_sum="sha256sum -c -"; else zig_sum="shasum -a 256 -c -"; fi
    mkdir -p "$zig_cache"
    [ -f "$zig_cache/$ZIG_ARCHIVE" ] || curl -fL -o "$zig_cache/$ZIG_ARCHIVE" "$ZIG_URL"
    # The digest proves the file is exactly the archive that the Zig project published.
    echo "$ZIG_SHA256  $zig_cache/$ZIG_ARCHIVE" | $zig_sum \
        || fail "Checksum mismatch: delete $zig_cache/$ZIG_ARCHIVE and retry."

    # Unpack beside the final folder first, so an interrupted run leaves no half-installed Zig.
    zig_tmp=$ZIG_PREFIX.tmp.$$
    mkdir -p "$zig_tmp"
    case "$ZIG_ARCHIVE" in
        *.zip)
            # Git for Windows has neither unzip nor a tar that reads zip files, but
            # PowerShell is always there. cygpath -w gives it Windows-style paths.
            # The zip holds one top folder (zig-x86_64-windows-0.17.0/), so unpack
            # into a scratch folder and move that folder's content up.
            powershell -NoProfile -Command \
                "Expand-Archive -LiteralPath '$(cygpath -w "$zig_cache/$ZIG_ARCHIVE")' -DestinationPath '$(cygpath -w "$zig_tmp.x")'" \
                || { rm -rf "$zig_tmp" "$zig_tmp.x"; fail "Unpacking failed. See the messages above."; }
            mv "$zig_tmp.x"/*/* "$zig_tmp"/ \
                || { rm -rf "$zig_tmp" "$zig_tmp.x"; fail "Unpacking failed. See the messages above."; }
            rm -rf "$zig_tmp.x" ;;
        *)
            # --strip-components=1 drops the top folder of the tarball (zig-x86_64-linux-0.17.0/).
            tar -xJf "$zig_cache/$ZIG_ARCHIVE" -C "$zig_tmp" --strip-components=1 \
                || { rm -rf "$zig_tmp"; fail "Unpacking failed. See the messages above."; } ;;
    esac
    rm -rf "$ZIG_PREFIX"
    mv "$zig_tmp" "$ZIG_PREFIX"
}

step "1/2 Check whether Zig is installed"
explain "WHY: zig compiles hello.zig; without it the program cannot be built."
if [ -x "$ZIG" ]; then
    ok "Zig found: $("$ZIG" version 2>&1 | head -n 1) ($ZIG)"
    exit 0
fi
warn "Zig is not installed at $ZIG."

step "2/2 Install Zig $ZIG_VERSION"
explain "WHY: the official archive is a complete Zig that needs no installer and no sudo."
if [ -n "$ZIG_TARGET" ]; then
    install_zig_archive
else
    explain "zig-env.sh pins archives for macOS Intel, Linux x86_64 and Windows x86_64 only."
    explain "Take the URL and digest for your system from https://ziglang.org/download/index.json,"
    explain "add a case for it in zig-env.sh, and run ./install.sh again."
    fail "This platform is not verified for this implementation."
fi

[ -x "$ZIG" ] || fail "'$ZIG' was not installed. See the messages above."
ok "Zig $ZIG_VERSION is ready in $ZIG_PREFIX. Next: ./build.sh"
