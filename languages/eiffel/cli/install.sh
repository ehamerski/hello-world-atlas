#!/bin/sh
# install.sh - Eiffel cli: check (and optionally install) the Gobo Eiffel compiler
#
# WHAT: checks that gec, the Gobo Eiffel compiler, is on your PATH. If it is
#       missing, shows the Homebrew command and runs it only if you answer
#       "y". Nothing is installed silently and sudo is never used.
# WHY:  gec compiles Eiffel (.e files) to C and then to a native program.
#       Gobo is a free (MIT-licensed) Eiffel library and compiler project.
#       The Homebrew formula "gobo" ships a ready-built binary (a "bottle"),
#       so nothing is compiled on your computer.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine). Linux x86_64 and
# Windows x86_64 (Git Bash) use the project's release archive (Linux tested in an Ubuntu
# container; Windows runs only on the CI runner). macOS Apple Silicon and WSL are
# documented but NOT verified for this implementation.
# Sources for the install commands and the licence: the Homebrew formula
# (`brew info gobo`, licence MIT, version 26.03) and https://www.gobosoft.com/ .

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/warn/fail, TF_OS, has_cmd, install_pkg.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# GOBO_* (the Linux and Windows archives) and PATH (see eiffel-env.sh).
# shellcheck source=eiffel-env.sh
. ./eiffel-env.sh

# install_gobo_archive - download the Gobo Eiffel archive, check its digest, unpack it into
# $GOBO_PREFIX (no sudo). Linux gets a .tar.xz; Windows gets a .7z.
install_gobo_archive() {
    gobo_cache=${XDG_CACHE_HOME:-$HOME/.cache}/hello-world-eiffel
    explain "Download $GOBO_ARCHIVE (about 70 MB) from the Gobo releases on GitHub into"
    explain "$gobo_cache, check its SHA-256 digest, and unpack it into $GOBO_PREFIX."
    confirm "Install Gobo Eiffel $GOBO_VERSION now?" \
        || { warn "Skipped. Run ./install.sh again when you are ready."; exit 1; }
    has_cmd curl || fail "curl is missing. Install curl, then run ./install.sh again."
    # Git Bash ships sha256sum but not shasum; macOS ships shasum but not sha256sum.
    if has_cmd sha256sum; then gobo_sum="sha256sum -c -"; else gobo_sum="shasum -a 256 -c -"; fi
    mkdir -p "$gobo_cache"
    [ -f "$gobo_cache/$GOBO_ARCHIVE" ] || curl -fL -o "$gobo_cache/$GOBO_ARCHIVE" "$GOBO_URL"
    # The digest proves the file is exactly the archive that the Gobo project published.
    echo "$GOBO_SHA256  $gobo_cache/$GOBO_ARCHIVE" | $gobo_sum \
        || fail "Checksum mismatch: delete $gobo_cache/$GOBO_ARCHIVE and retry."

    # Unpack beside the final folder first, so an interrupted run leaves no half-installed Gobo.
    gobo_tmp=$GOBO_PREFIX.tmp.$$
    mkdir -p "$gobo_tmp"
    case "$GOBO_ARCHIVE" in
        *.7z)
            # Git for Windows cannot read .7z. 7-Zip is on GitHub's Windows images and on
            # many PCs; Windows 11 also has a tar.exe (bsdtar) that reads .7z. cygpath -w
            # gives them Windows-style paths.
            gobo_win=$(cygpath -w "$gobo_cache/$GOBO_ARCHIVE")
            gobo_out=$(cygpath -w "$gobo_tmp")
            if [ -x "/c/Program Files/7-Zip/7z.exe" ]; then
                "/c/Program Files/7-Zip/7z.exe" x -y "-o$gobo_out" "$gobo_win" >/dev/null
            elif [ -x /c/Windows/System32/tar.exe ]; then
                /c/Windows/System32/tar.exe -xf "$gobo_win" -C "$gobo_out"
            else
                rm -rf "$gobo_tmp"
                fail "No tool to unpack a .7z file. Install 7-Zip (https://www.7-zip.org/), then run ./install.sh again."
            fi \
                || { rm -rf "$gobo_tmp"; fail "Unpacking failed. See the messages above."; }
            # The archive holds one top folder, gobo/: move its content up.
            mv "$gobo_tmp"/gobo/* "$gobo_tmp"/gobo/.[!.]* "$gobo_tmp"/ 2>/dev/null || true
            rmdir "$gobo_tmp/gobo" 2>/dev/null || true
            [ -f "$gobo_tmp/bin/gec$GOBO_EXE" ] \
                || { rm -rf "$gobo_tmp"; fail "gec$GOBO_EXE was not found in the archive. See the messages above."; } ;;
        *)
            # --strip-components=1 drops the top folder of the tarball (gobo/).
            tar -xJf "$gobo_cache/$GOBO_ARCHIVE" -C "$gobo_tmp" --strip-components=1 \
                || { rm -rf "$gobo_tmp"; fail "Unpacking failed. See the messages above."; } ;;
    esac
    rm -rf "$GOBO_PREFIX"
    mv "$gobo_tmp" "$GOBO_PREFIX"
    # Read eiffel-env.sh again: the bin folder exists now, so it goes on PATH.
    . ./eiffel-env.sh
}

step "1/2 Check whether the Gobo Eiffel compiler (gec) is installed"
explain "WHY: gec turns hello.e into a native program."
if has_cmd gec; then
    ok "gec found: $(command -v gec)"
    exit 0
fi
warn "gec is not on PATH."

step "2/2 Install the Gobo Eiffel compiler"
explain "WHY: gec is distributed as the Homebrew formula 'gobo' (a ready-built bottle) on macOS,"
explain "     and as a ready-built archive from the Gobo project on Linux and Windows."
case "$TF_OS" in
    macos-intel|macos-arm)
        has_cmd brew || fail "Homebrew is missing. Install it from https://brew.sh first."
        install_pkg "Gobo Eiffel (Homebrew formula gobo)" brew install gobo || exit 1 ;;
    *)
        [ -n "$GOBO_ARCHIVE" ] \
            || fail "No Gobo archive is pinned for this system. Install Gobo from https://www.gobosoft.com/"
        install_gobo_archive ;;
esac

has_cmd gec || fail "gec is still not on PATH. Open a new terminal and run ./install.sh again."
ok "Gobo Eiffel is ready. Next: ./build.sh"
