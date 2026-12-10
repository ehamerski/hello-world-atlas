# shellcheck shell=sh
# eiffel-env.sh - Eiffel cli: where gec is, shared by install.sh, build.sh and run.sh
#                 (sourced, not run: it only sets variables and PATH)
#
# WHAT: on Linux x86_64 and Windows x86_64, sets GOBO_* (the Gobo Eiffel release that
#       install.sh downloads from the project's GitHub releases) and puts its bin/ folder
#       on PATH when it is installed. On macOS it sets nothing: Homebrew installs gec.
# WHY:  Homebrew's "gobo" formula exists for macOS and Linuxbrew only. The Gobo project
#       publishes a ready-built archive per platform, which needs no installer and no sudo,
#       so it goes into a folder in your home directory. The Linux and Windows archives
#       hold their own C compiler (a copy of Zig, which is Gobo's default C compiler:
#       "default c_compiler: zig" in bin/install.sh), so no gcc is needed.
#
# The digests are the "digest" field that the GitHub releases API shows for each asset of
# https://github.com/gobo-eiffel/gobo/releases/tag/gobo-26.11 (read on 2026-12-08).
# The archive names contain a "+", written %2B in the URL.

# shellcheck disable=SC2034  # GOBO_VERSION, GOBO_ARCHIVE and GOBO_SHA256 are used by install.sh
GOBO_VERSION=26.11
GOBO_TAG=gobo-$GOBO_VERSION
GOBO_ARCHIVE=
GOBO_URL_NAME=
GOBO_SHA256=
GOBO_EXE=
case "$TF_OS-$(uname -m)" in
    linux-x86_64)
        GOBO_ARCHIVE=gobo-linux-x86_64-26.11.30+348401b.tar.xz
        GOBO_SHA256=11fdffbd743102fb04f4ed3968230e175aa1e9f0508781464bc097d9f6aaba89 ;;
    windows-*)
        GOBO_ARCHIVE=gobo-windows-x86_64-26.11.30+348401b.7z
        GOBO_SHA256=c981089337e90ffcb45e0abcf37bb57bc2e99f444b1426cd8351c465ff74a7b8
        GOBO_EXE=.exe ;;
esac
GOBO_URL=https://github.com/gobo-eiffel/gobo/releases/download/$GOBO_TAG/$(printf '%s' "$GOBO_ARCHIVE" | sed 's/+/%2B/g')
# Override with: GOBO_PREFIX=/some/dir ./install.sh (and the same for build.sh and run.sh)
GOBO_PREFIX=${GOBO_PREFIX:-$HOME/.local/gobo-$GOBO_VERSION}
if [ -d "$GOBO_PREFIX/bin" ]; then
    PATH=$GOBO_PREFIX/bin:$PATH
fi
export PATH
