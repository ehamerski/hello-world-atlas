# shellcheck shell=sh
# julia-env.sh - Julia cli: where Julia is, shared by install.sh and run.sh
#                (sourced, not run: it only sets variables and PATH)
#
# WHAT: sets JULIA_VERSION, JULIA_ARCHIVE, JULIA_URL, JULIA_SHA256, JULIA_PREFIX, JULIA (the
#       interpreter), and puts $JULIA_PREFIX/bin first on PATH.
# WHY:  Julia is installed from the official tarball of the Julia project into a
#       folder in your home directory, so no package manager and no sudo is needed,
#       and the scripts find the same Julia every time, whatever your shell PATH is.
#
# JULIA_SHA256 is the SHA-256 digest of the archive at JULIA_URL (macOS Intel, Linux x86_64
# or Windows x86_64). The Julia project publishes them in
# https://julialang-s3.julialang.org/bin/checksums/julia-1.13.4.sha256; the macOS value was
# read on 2026-11-20, the Linux and Windows values on 2026-12-08. The project also publishes a GPG
# signature (the same URL plus ".asc"), made with the Julia Release Signing Key
# (fingerprint 64B779A570972FFF7BFC2B54EAD471E1A1F2C10A, in use since v1.13.0-rc2, as
# https://julialang.org/downloads/manual-downloads/ states). install.sh checks the SHA-256
# digest only; README.md shows how to check the signature by hand.
# Other platforms: take the archive and digest from
# https://julialang.org/downloads/manual-downloads/ and add a case below.

# shellcheck disable=SC2034  # JULIA_VERSION, JULIA_ARCHIVE and JULIA_SHA256 are used by install.sh
JULIA_VERSION=1.13.4
JULIA_BASE=https://julialang-s3.julialang.org/bin
# Empty for a platform without a pinned archive (install.sh then stops with a message).
JULIA_ARCHIVE=
JULIA_URL=
JULIA_SHA256=
JULIA_EXE=
case "$TF_OS-$(uname -m)" in
    macos-intel-*)
        JULIA_ARCHIVE=julia-$JULIA_VERSION-mac64.tar.gz
        JULIA_URL=$JULIA_BASE/mac/x64/1.13/$JULIA_ARCHIVE
        JULIA_SHA256=c84de0fcb4268841f296fd56c47c27383d81358033428389b0d1882b110b9bcd ;;
    linux-x86_64)
        JULIA_ARCHIVE=julia-$JULIA_VERSION-linux-x86_64.tar.gz
        JULIA_URL=$JULIA_BASE/linux/x64/1.13/$JULIA_ARCHIVE
        JULIA_SHA256=cf1658f13b91facccd57d41464d7125a0e48a1d24f49062d71532d04d4ec4130 ;;
    windows-*)
        JULIA_ARCHIVE=julia-$JULIA_VERSION-win64.zip
        JULIA_URL=$JULIA_BASE/winnt/x64/1.13/$JULIA_ARCHIVE
        JULIA_SHA256=ce956aa7c158be0e87be8b0857d950afab3b54e061e1b08f868087731d81417c
        JULIA_EXE=.exe ;;
esac
# Override with: JULIA_PREFIX=/some/dir ./install.sh (and the same for run.sh)
JULIA_PREFIX=${JULIA_PREFIX:-$HOME/.local/julia-$JULIA_VERSION}
JULIA=$JULIA_PREFIX/bin/julia$JULIA_EXE
PATH=$JULIA_PREFIX/bin:$PATH
export PATH
