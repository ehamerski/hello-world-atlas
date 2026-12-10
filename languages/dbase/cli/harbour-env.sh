# shellcheck shell=sh
# harbour-env.sh - dBASE III Plus cli: where Harbour is, shared by install.sh
#                  and build.sh (sourced, not run: it only sets variables and PATH)
#
# WHAT: sets HB_VERSION, HB_SRC_SHA256, HB_DIR, and puts $HB_DIR/bin on PATH
#       when hbmk2 is there.
# WHY:  Harbour is the free, open-source xBase compiler (Clipper-compatible, with
#       dBASE-style commands such as ? and ??). The original dBASE III Plus is
#       proprietary DOS software and cannot be run here (see README.md). Harbour
#       3.2.0 is built from its official source release into your home folder.
#
# HB_SRC_SHA256 is the SHA-256 digest of harbour-3.2.0.src.tar.gz from
# https://github.com/harbour/core/releases/tag/v3.2.0 . The file used on the
# development machine had this digest (checked 2026-11-01). Its licence is in the
# LICENSE.txt file of the source archive (the Harbour project's GPL-compatible
# licence with exceptions; see README.md).

# shellcheck disable=SC2034  # the SHA256 value is used by install.sh
HB_VERSION=3.2.0
HB_SRC_SHA256=48cdab059c8b933ab033868e6cbaa33f5e09a80d42c3d7e5b8299a957ab2989e
# Windows: the project's ready-made build for the MinGW-w64 C compiler. It holds Harbour only
# (no C compiler: the Windows image of GitHub Actions has MinGW-w64 gcc already). SHA-256 as
# published for the asset on https://github.com/harbour/core/releases/tag/v3.2.0 (GitHub
# releases API).
# shellcheck disable=SC2034  # used by install.sh
HB_WIN_SHA256=d579c6cca2f242face0f08302880953d7dbe1a8d16747c795977f5325060fe6a
HB_DIR=${HB_DIR:-$HOME/.local/harbour-$HB_VERSION}
# On Windows the file is hbmk2.exe.
if [ -x "$HB_DIR/bin/hbmk2" ] || [ -x "$HB_DIR/bin/hbmk2.exe" ]; then
    PATH=$HB_DIR/bin:$PATH
fi
export HB_DIR PATH
