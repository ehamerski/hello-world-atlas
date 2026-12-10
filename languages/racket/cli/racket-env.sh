# shellcheck shell=sh
# racket-env.sh - Racket cli: where Racket is, shared by install.sh and run.sh
#                 (sourced, not run: it only sets variables and PATH)
#
# WHAT: sets RACKET_VERSION, RACKET_FILE, RACKET_URL, RACKET_SHA256, RACKET_PREFIX and
#       RACKET_BIN, and puts the Racket bin folder on PATH for the scripts that source it.
# WHY:  Racket is installed from the project's own tarball into a folder in your home
#       directory, so no package manager and no sudo are needed. The tarball holds one
#       folder named racket, so the programs are in $RACKET_PREFIX/racket/bin (not in
#       $RACKET_PREFIX/bin). The PATH change lasts only while a script runs; your shell
#       is not changed.
#
# RACKET_SHA256 is the SHA-256 digest that the official release page
# (https://download.racket-lang.org/releases/9.3/) shows for this file. The project
# publishes the digest on that page and no signature, so the digest is the only check.
# The file is Racket 9.3 "minimal" (Minimal Racket, which has just enough to install more
# with raco pkg), CS variant, for macOS x86_64. Racket is licensed under MIT and
# Apache-2.0 (see the README in the archive).

# shellcheck disable=SC2034  # the SHA256, URL and EXE values are used by install.sh
RACKET_VERSION=9.3
# Minimal Racket, CS variant, one archive per platform. Every digest below is the one the
# release page shows for that file (read on 2026-12-08; the macOS value is unchanged since
# 2026-11).
#   macOS Intel : racket-minimal-9.3-x86_64-macosx-cs.tgz
#   Linux x86_64: racket-minimal-9.3-x86_64-linux-cs.tgz
#   Windows x64 : racket-minimal-9.3-x86_64-win32-cs.tgz
# Empty RACKET_FILE means no pinned archive for this platform.
RACKET_FILE=
RACKET_SHA256=
# RACKET_EXE: the Windows program is Racket.exe, and it sits in the top folder of the
# archive (racket/), not in racket/bin as on macOS and Linux.
RACKET_EXE=
RACKET_BINDIR=bin
case "$TF_OS-$(uname -m)" in
    macos-intel-*)
        RACKET_FILE=racket-minimal-$RACKET_VERSION-x86_64-macosx-cs.tgz
        RACKET_SHA256=f427944a13d53097dad58f26e62749b7883ffa4e5dd6e86dcd6224e16e57c6ae ;;
    linux-x86_64)
        RACKET_FILE=racket-minimal-$RACKET_VERSION-x86_64-linux-cs.tgz
        RACKET_SHA256=8f469b7e93645fc876594470d884775aafff7688f530fd38be873fb44c71ca6a ;;
    windows-*)
        RACKET_FILE=racket-minimal-$RACKET_VERSION-x86_64-win32-cs.tgz
        RACKET_SHA256=eebeb6b02056bcc4196fe5fe843f8412402f247bae5fe297a1adcbc09edec471
        RACKET_EXE=.exe
        RACKET_BINDIR=. ;;
esac
RACKET_URL=https://download.racket-lang.org/releases/$RACKET_VERSION/installers/$RACKET_FILE
RACKET_PREFIX=${RACKET_PREFIX:-$HOME/.local/racket-$RACKET_VERSION}
RACKET_BIN=$RACKET_PREFIX/racket/$RACKET_BINDIR
export RACKET_PREFIX
PATH=$RACKET_BIN:$PATH
export PATH
