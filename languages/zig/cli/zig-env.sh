# shellcheck shell=sh
# zig-env.sh - Zig cli: where Zig is, shared by install.sh, build.sh and run.sh
#              (sourced, not run: it only sets variables and PATH)
#
# WHAT: sets ZIG_VERSION, ZIG_URL, ZIG_ARCHIVE, ZIG_SHA256, ZIG_PREFIX, ZIG (the compiler), and puts
#       $ZIG_PREFIX first on PATH.
# WHY:  Zig is installed from the official tarball of the Zig project into a folder in
#       your home directory, so no package manager and no sudo is needed, and the scripts
#       find the same compiler every time, whatever your shell PATH is. The tarball holds
#       the zig program and its standard library (the lib/ folder) side by side.
#
# ZIG_SHA256 is the SHA-256 digest of the tarball (or, on Windows, the zip) at ZIG_URL.
# The Zig project publishes it in https://ziglang.org/download/index.json (field "shasum"
# of "0.17.0" / "x86_64-macos", "x86_64-linux" or "x86_64-windows"). The macOS value was
# checked against a downloaded copy on 2026-11-11 and against the index on 2026-11-12; the
# Linux and Windows values were read from the index on 2026-12-08.
# The download page also lists a minisign signature for each file; install.sh checks the
# SHA-256 digest only.
# Other platforms: take the URL and digest from the same index and add a case below.

# shellcheck disable=SC2034  # ZIG_VERSION, ZIG_SHA256 and ZIG_ARCHIVE are used by install.sh
ZIG_VERSION=0.17.0
# ZIG_TARGET is the name the Zig download index uses for this computer. It is empty
# for a platform without a pinned archive (install.sh then stops with a message).
ZIG_TARGET=
ZIG_EXE=
ZIG_ARCHIVE=
ZIG_SHA256=
case "$TF_OS-$(uname -m)" in
    macos-intel-*)
        ZIG_TARGET=x86_64-macos
        ZIG_ARCHIVE=zig-x86_64-macos-$ZIG_VERSION.tar.xz
        ZIG_SHA256=4f9a1c5269aa17ebda5e6d3c2b89d6cbf36f7d2b22a0306e9ab98f25f95529c6 ;;
    linux-x86_64)
        ZIG_TARGET=x86_64-linux
        ZIG_ARCHIVE=zig-x86_64-linux-$ZIG_VERSION.tar.xz
        ZIG_SHA256=1cbe9df9f27e6b78d14ccbca43b6703a404ef79ef1c463de901d7f088d4e2026 ;;
    windows-*)
        # The Windows archive is a zip with zig.exe at its top level.
        ZIG_TARGET=x86_64-windows
        ZIG_EXE=.exe
        ZIG_ARCHIVE=zig-x86_64-windows-$ZIG_VERSION.zip
        ZIG_SHA256=b5663f69581dcf391293fbf16c06cb80d81d806545ce618b4d0bab7f0eb8c428 ;;
esac
ZIG_URL=https://ziglang.org/download/$ZIG_VERSION/$ZIG_ARCHIVE
# Override with: ZIG_PREFIX=/some/dir ./install.sh (and the same for build.sh and run.sh)
ZIG_PREFIX=${ZIG_PREFIX:-$HOME/.local/zig-${ZIG_TARGET:-unknown}-$ZIG_VERSION}
ZIG=$ZIG_PREFIX/zig$ZIG_EXE
PATH=$ZIG_PREFIX:$PATH
export PATH
