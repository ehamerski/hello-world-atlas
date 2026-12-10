#!/bin/sh
# install.sh - Smalltalk cli: check (and optionally install) GNU Smalltalk
#
# WHAT: checks that GNU Smalltalk (gst) is installed. If it is missing,
#       shows the official install command for your operating system and
#       runs it only if you answer "y". Nothing is installed silently and
#       sudo is never hidden.
# WHY:  GNU Smalltalk (gst) is the interpreter that runs hello.st. It is
#       the free implementation of the Smalltalk language, maintained by
#       the GNU Project.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the dev machine; Homebrew). Linux (tested in an
# Ubuntu 24.04 container) and Windows (Git Bash with MSYS2; runs only on the CI
# runner) build the official 3.2.5 source release, see gst-env.sh.
# Sources for the install commands:
#   https://www.gnu.org/software/smalltalk/
#   https://formulae.brew.sh/formula/gnu-smalltalk

set -eu

cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# shellcheck source=./gst-env.sh
. ./gst-env.sh

TOOL="gst"
TOOL_NAME="GNU Smalltalk"

# build_gst - download the source release, check its SHA-256 digest, and build and install it
# into $GST_PREFIX (apt needs sudo on Linux only for the build tools).
build_gst() {
    gst_cache=${XDG_CACHE_HOME:-$HOME/.cache}/hello-world-smalltalk
    gst_tar=smalltalk-$GST_VERSION.tar.xz
    explain "Download $gst_tar from ftp.gnu.org, check its SHA-256 digest, build it with make"
    explain "(a few minutes) and install it into $GST_PREFIX."
    confirm "Build GNU Smalltalk $GST_VERSION now?" || { warn "Skipped. Run ./install.sh again when you are ready."; return 1; }
    if [ "$TF_OS" = windows ]; then
        # Git Bash has neither make nor a C compiler; MSYS2 (C:\msys64, pre-installed on the
        # GitHub windows-latest image) has both as packages and builds in its own shell.
        [ -x /c/msys64/usr/bin/bash.exe ] \
            || fail "MSYS2 was not found in C:\\msys64. Install it from https://www.msys2.org/ first."
        install_pkg "build tools (MSYS2 packages)" /c/msys64/usr/bin/bash.exe -lc \
            "pacman -Sy --noconfirm --needed make gcc gawk zip unzip libffi-devel gmp-devel zlib-devel pkgconf tar xz" || return 1
    else
        # The configure script asks for gawk and InfoZIP (zip); libffi, gmp and zlib are linked in.
        install_pkg "GNU Smalltalk build tools (apt)" sudo apt-get install -y \
            build-essential xz-utils gawk zip unzip libffi-dev libgmp-dev zlib1g-dev pkg-config curl || return 1
    fi
    has_cmd curl || fail "curl is missing. Install curl, then run ./install.sh again."
    mkdir -p "$gst_cache"
    [ -f "$gst_cache/$gst_tar" ] || curl -fL -o "$gst_cache/$gst_tar" "$GST_URL"
    # Git Bash and Linux have sha256sum; macOS has shasum.
    if has_cmd sha256sum; then gst_sum="sha256sum -c -"; else gst_sum="shasum -a 256 -c -"; fi
    echo "$GST_SHA256  $gst_cache/$gst_tar" | $gst_sum \
        || fail "Checksum mismatch: delete $gst_cache/$gst_tar and retry."
    rm -rf "${gst_cache:?}/smalltalk-$GST_VERSION"
    tar -xJf "$gst_cache/$gst_tar" -C "$gst_cache"
    # No GUI, Emacs, Tcl/Tk, X11 or SDL bindings (hello.st needs none); -fcommon and the
    # -Wno flags let this 2013 code compile with current gcc.
    gst_cflags="-O2 -fcommon -std=gnu99 -Wno-error -Wno-implicit-function-declaration -Wno-incompatible-pointer-types -Wno-int-conversion"
    gst_build="cd '$gst_cache/smalltalk-$GST_VERSION' && ./configure --prefix='$GST_PREFIX' --disable-gtk --disable-emacs --without-tcl --without-tk --without-x --without-sdl --without-readline --disable-dld CFLAGS='$gst_cflags' && make && make install"
    if [ "$TF_OS" = windows ]; then
        # Two defects in the 3.2.5 Cygwin/MSYS files (libgst/sysdep/cygwin/), reported by gcc 16:
        #  - timer.c raises a signal called "kind", a variable that does not exist in that function
        #    (the build stops with "'kind' undeclared"); the function waits for SIGALRM, as line 93 of
        #    the same file does, so the call becomes raise (SIGALRM).
        #  - findexec.c has "return NULL;" in a void function, which gcc 14 and later reject
        #    unless -Wno-return-mismatch is given.
        sed 's/raise (kind);/raise (SIGALRM);/' "$gst_cache/smalltalk-$GST_VERSION/libgst/sysdep/cygwin/timer.c" > "$gst_cache/timer.c.new" \
            && mv "$gst_cache/timer.c.new" "$gst_cache/smalltalk-$GST_VERSION/libgst/sysdep/cygwin/timer.c"
        grep -q 'raise (SIGALRM);' "$gst_cache/smalltalk-$GST_VERSION/libgst/sysdep/cygwin/timer.c" \
            || fail "Could not patch libgst/sysdep/cygwin/timer.c."
        gst_cflags="$gst_cflags -Wno-return-mismatch"
        # libgst/sysdep/cygwin/findexec.c calls cygwin_conv_to_posix_path, which current Cygwin/MSYS
        # runtimes no longer export, so linking libgst stopped with "undefined reference to
        # cygwin_conv_to_posix_path". Its replacement is cygwin_conv_path (declared in
        # <sys/cygwin.h>, https://cygwin.com/cygwin-api/func-cygwin-conv-path.html);
        # CCP_WIN_A_TO_POSIX converts a Win32 path to a POSIX path, the same direction.
        gst_findexec="$gst_cache/smalltalk-$GST_VERSION/libgst/sysdep/cygwin/findexec.c"
        sed -e 's|cygwin_conv_to_posix_path (location, location_as_posix_path);|cygwin_conv_path (CCP_WIN_A_TO_POSIX, location, location_as_posix_path, sizeof (location_as_posix_path));|' \
            -e 's|^#include "gstpriv.h"$|#include "gstpriv.h"\n#include <sys/cygwin.h>|' "$gst_findexec" > "$gst_findexec.new" \
            && mv "$gst_findexec.new" "$gst_findexec"
        grep -q 'CCP_WIN_A_TO_POSIX' "$gst_findexec" && grep -q 'sys/cygwin.h' "$gst_findexec" \
            || fail "Could not patch libgst/sysdep/cygwin/findexec.c."
        # snprintfv/snprintfv/compat.in (configure turns it into compat.h) ends with
        # "#define boolean compatboolean". interp.c includes it before <windows.h>, whose
        # headers then declare "typedef unsigned char boolean;" and "typedef boolean BOOLEAN;".
        # The macro rewrites both lines, and gcc stops with "conflicting types for
        # 'compatboolean'" and "for 'BOOLEAN'". Including <windows.h> first lets it declare its
        # own types before the macro exists; its include guards then make the later include in
        # interp.c do nothing. awk (not sed -i) keeps the edit portable across Git Bash and macOS.
        gst_compat="$gst_cache/smalltalk-$GST_VERSION/snprintfv/snprintfv/compat.in"
        awk '/^#ifndef FALSE$/ && !done { print "#if defined __CYGWIN__"; print "#  include <windows.h>"; print "#endif"; done = 1 } { print }' \
            "$gst_compat" > "$gst_compat.new" && mv "$gst_compat.new" "$gst_compat"
        grep -q 'include <windows.h>' "$gst_compat" || fail "Could not patch snprintfv/snprintfv/compat.in."
        # configure guessed the host "x86_64-w64-mingw32" while the compiler is the MSYS gcc, which
        # defines __CYGWIN__ and not _WIN32. For a mingw host the bundled libtool writes its
        # executable wrapper (lt-gst.c) with _spawnv (_P_WAIT, ...), and the MSYS headers have
        # neither, so linking gst stopped with "'_P_WAIT' undeclared". The MSYS runtime is a
        # Cygwin derivative, so name the host as Cygwin: libtool then writes the wrapper with
        # execv, and the libgst/sysdep/cygwin files patched above match the host.
        gst_build="cd '$gst_cache/smalltalk-$GST_VERSION' && ./configure --build=x86_64-pc-cygwin --host=x86_64-pc-cygwin --prefix='$GST_PREFIX' --disable-gtk --disable-emacs --without-tcl --without-tk --without-x --without-sdl --without-readline --disable-dld CFLAGS='$gst_cflags' && make && make install"
        /c/msys64/usr/bin/bash.exe -lc "$gst_build" || fail "Building GNU Smalltalk failed. See the messages above."
    else
        sh -c "$gst_build" || fail "Building GNU Smalltalk failed. See the messages above."
    fi
}

step "1/2 Check whether $TOOL_NAME is installed"
explain "WHY: hello.st is run by the GNU Smalltalk interpreter ('$TOOL')."
if has_cmd "$TOOL"; then
    ok "$TOOL_NAME found: $("$TOOL" --version 2>&1 | head -n 1)"
    exit 0
fi
warn "$TOOL_NAME is not installed."

step "2/2 Install $TOOL_NAME"
explain "WHY: GNU Smalltalk is the free Smalltalk implementation from the GNU Project."
case "$TF_OS" in
    macos-intel|macos-arm)
        has_cmd brew || fail "Homebrew is missing. Install it from https://brew.sh first."
        install_pkg "$TOOL_NAME" brew install gnu-smalltalk ;;
    linux|windows)
        build_gst || exit 1 ;;
    *)
        fail "Unknown OS. Install $TOOL_NAME by hand: https://www.gnu.org/software/smalltalk/" ;;
esac

has_cmd "$TOOL" || fail "$TOOL_NAME is still not on PATH. Open a new terminal and retry."
ok "$TOOL_NAME is ready. Next: ./run.sh"
