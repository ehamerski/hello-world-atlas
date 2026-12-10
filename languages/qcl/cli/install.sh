#!/bin/sh
# install.sh - QCL cli: check (and optionally install) the QCL interpreter 0.6.7
#
# WHAT: checks that the QCL interpreter (qcl) is in $QCL_PREFIX (see qcl-env.sh). If it is
#       missing, offers to download the author's source archive, check its SHA-256 digest,
#       build it with make and copy the interpreter and its library into $QCL_PREFIX. Nothing
#       is installed without your "y", and sudo is never used.
# WHY:  QCL (Quantum Computation Language) is a quantum programming language and simulator.
#       It runs on a classical computer and simulates quantum circuits, so no quantum hardware
#       is needed for Hello World. It is built from source because no package manager ships it.
# HOW:  ./install.sh       (run once; safe to run again)
#
# Platforms: macOS Intel (verified on the development machine). Linux (Debian/Ubuntu: apt
# installs the build tools; tested in an Ubuntu container) and Windows (Git Bash: MSYS2 builds
# it; runs only on the CI runner) are supported by the script. macOS Apple Silicon and WSL are
# NOT verified.
# Sources: the QCL source archive (URL and digest in qcl-env.sh), the Homebrew formula
# "readline" (brew info readline) on macOS, the Debian package libreadline-dev on Linux, and
# the MSYS2 packages (https://packages.msys2.org/) on Windows.

# -e: stop at the first failing command; -u: using an unset variable is an error.
set -eu

# Run from this script's folder so relative paths work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step/explain/ok/warn/fail, TF_OS, has_cmd, confirm, install_pkg, fix_developer_dir.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# QCL_VERSION, QCL_URL, QCL_SHA256, QCL_PREFIX, QCL, QCL_LIB, QCL_READLINE.
# shellcheck source=qcl-env.sh
. ./qcl-env.sh

# build_qcl_from_source - download the QCL source archive, check it, build it with make
# and copy the interpreter and its library into $QCL_PREFIX (no sudo).
build_qcl_from_source() {
    qcl_cache=${XDG_CACHE_HOME:-$HOME/.cache}/hello-world-qcl
    qcl_tgz=qcl-$QCL_VERSION.tgz
    explain "Download $qcl_tgz from the author's server into $qcl_cache, check its SHA-256"
    explain "digest, build it with make, and copy qcl and its lib/ folder into $QCL_PREFIX."
    confirm "Build QCL $QCL_VERSION now (a few minutes)?" \
        || { warn "Skipped. Run ./install.sh again when you are ready."; exit 1; }

    case "$TF_OS" in
        linux)
            # Debian/Ubuntu package names. GitHub's ubuntu runners have the compilers and make
            # but not flex, bison or the readline headers, so they are installed here.
            # -y answers apt's own question; the command is shown first by install_pkg.
            qcl_missing=
            has_cmd make || qcl_missing="$qcl_missing build-essential"
            has_cmd c++ || qcl_missing="$qcl_missing build-essential"
            has_cmd flex || qcl_missing="$qcl_missing flex"
            { has_cmd bison || has_cmd yacc; } || qcl_missing="$qcl_missing bison"
            [ -f "$QCL_READLINE/include/readline/readline.h" ] || qcl_missing="$qcl_missing libreadline-dev"
            if [ -n "$qcl_missing" ]; then
                # shellcheck disable=SC2086  # one argument per package, on purpose
                install_pkg "the QCL build tools (apt packages:$qcl_missing)" \
                    sudo apt-get install -y $qcl_missing || exit 1
            fi ;;
        windows)
            # Git Bash has no compiler. MSYS2 (pre-installed on GitHub's Windows images in
            # C:\msys64, https://www.msys2.org/) packages the tools. QCL is a Unix program, so it
            # is built in MSYS2's POSIX environment (/usr), not with the MinGW compilers, and
            # qcl.exe needs MSYS2's usr/bin on PATH to find its DLLs (see qcl-env.sh).
            [ -x "$MSYS2_ROOT/usr/bin/bash.exe" ] \
                || fail "MSYS2 was not found in $MSYS2_ROOT. Install it from https://www.msys2.org/ first."
            qcl_pkgs="make gcc flex bison libreadline-devel ncurses-devel"
            # pacman -Q asks the local package database (no network).
            qcl_need=
            for qcl_p in $qcl_pkgs; do
                "$MSYS2_ROOT/usr/bin/bash.exe" -lc "pacman -Q $qcl_p" >/dev/null 2>&1 || qcl_need="$qcl_need $qcl_p"
            done
            if [ -n "$qcl_need" ]; then
                install_pkg "the QCL build tools (MSYS2 packages:$qcl_need)" \
                    "$MSYS2_ROOT/usr/bin/bash.exe" -lc "pacman -Sy --noconfirm --needed$qcl_need" || exit 1
            fi ;;
        *)
            has_cmd make || fail "make is missing. Run: xcode-select --install"
            has_cmd c++ || fail "A C++ compiler is missing. Run: xcode-select --install"
            has_cmd flex || fail "flex is missing. Run: xcode-select --install"
            has_cmd bison || has_cmd yacc || fail "bison (or yacc) is missing. Run: xcode-select --install"
            if [ ! -f "$QCL_READLINE/include/readline/readline.h" ]; then
                warn "GNU readline headers were not found in $QCL_READLINE/include/readline."
                has_cmd brew || fail "Homebrew is missing. Install it from https://brew.sh, then run: brew install readline"
                install_pkg "GNU readline (Homebrew formula readline)" brew install readline || exit 1
                # The prefix is the same before and after the install; check the header is there now.
                [ -f "$QCL_READLINE/include/readline/readline.h" ] \
                    || fail "readline.h is still missing in $QCL_READLINE after brew install readline."
            fi ;;
    esac

    mkdir -p "$qcl_cache"
    # On Windows, Git Bash's curl uses the Windows certificate store (schannel). The
    # server's chain ends in a HARICA cross-signed root, and schannel on the GitHub
    # runner rejects it with CRYPT_E_REVOKED, although the server's own certificate
    # is valid (it verifies with OpenSSL). MSYS2's curl uses OpenSSL with MSYS2's CA
    # list, so the download uses it. Certificate checks stay on, and the SHA-256
    # below still proves the file.
    qcl_curl=curl
    if [ "${TF_OS:-}" = windows ] && [ -x "$MSYS2_ROOT/usr/bin/curl.exe" ]; then
        qcl_curl=$MSYS2_ROOT/usr/bin/curl.exe
    fi
    has_cmd "$qcl_curl" || fail "curl is missing. Install curl, then run ./install.sh again."
    [ -f "$qcl_cache/$qcl_tgz" ] || "$qcl_curl" -fL -o "$qcl_cache/$qcl_tgz" "$QCL_URL"
    # The checksum proves the file is exactly the QCL 0.6.7 archive.
    # Git Bash ships sha256sum but not shasum; macOS ships shasum but not sha256sum.
    if has_cmd sha256sum; then qcl_sum="sha256sum -c -"; else qcl_sum="shasum -a 256 -c -"; fi
    echo "$QCL_SHA256  $qcl_cache/$qcl_tgz" | $qcl_sum \
        || fail "Checksum mismatch: delete $qcl_cache/$qcl_tgz and retry."

    # On Windows, mktemp -d creates a path under Git Bash's /tmp (Program Files\Git\usr\tmp)
    # while MSYS2's bash resolves /tmp to /c/msys64/tmp — different locations. Use a fixed
    # subdirectory under the cache dir so both shells see the same path.
    if [ "$TF_OS" = windows ]; then
        qcl_src="$qcl_cache/qcl-src"
        rm -rf "$qcl_src"
        mkdir -p "$qcl_src"
    else
        qcl_src=$(mktemp -d)
    fi
    tar -xzf "$qcl_cache/$qcl_tgz" -C "$qcl_src"
    # PLOPT= and PLLIB= leave out the plot feature (it needs GNU libplotter). RLOPT and RLLIB
    # point the compiler and linker at GNU readline (Homebrew's on macOS, because macOS's readline
    # lacks rl_unbind_key; the system one on Linux).
    if [ "$TF_OS" = windows ]; then
        # make, gcc, flex and bison live in MSYS2's PATH, so run the build in MSYS2's own
        # bash (-l: a login shell, which sets up that PATH). Drive paths such as /c/Users/...
        # mean the same in Git Bash and in MSYS2.
        "$MSYS2_ROOT/usr/bin/bash.exe" -lc "cd '$qcl_src/qcl-$QCL_VERSION' && make PLOPT= PLLIB= RLOPT='-DQCL_USE_READLINE -I/usr/include' RLLIB='-L/usr/lib -lreadline -lncurses'" \
            || fail "Building QCL failed. See the messages above."
    else
        (
            cd "$qcl_src/qcl-$QCL_VERSION"
            make PLOPT= PLLIB= \
                RLOPT="-DQCL_USE_READLINE -I$QCL_READLINE/include" \
                RLLIB="-L$QCL_READLINE/lib -lreadline -lncurses"
        ) || fail "Building QCL failed. See the messages above."
    fi
    mkdir -p "$QCL_PREFIX/bin" "$QCL_PREFIX/lib"
    cp "$qcl_src/qcl-$QCL_VERSION/qcl$QCL_EXE" "$QCL_PREFIX/bin/qcl$QCL_EXE"
    cp -R "$qcl_src/qcl-$QCL_VERSION/lib/." "$QCL_PREFIX/lib/"
    rm -rf "$qcl_src"
}

step "1/2 Check whether the QCL interpreter is installed"
explain "WHY: qcl runs hello.qcl on a classical computer, simulating the quantum parts."
if [ -x "$QCL" ]; then
    ok "QCL found: $QCL"
    exit 0
fi
warn "QCL is not installed at $QCL."

step "2/2 Install QCL $QCL_VERSION"
explain "WHY: QCL is distributed as a source archive, so it is built on your computer (see qcl-env.sh)."
case "$TF_OS" in
    macos-intel|macos-arm|linux|windows)
        fix_developer_dir
        build_qcl_from_source ;;
    *)
        fail "Unknown OS. Build QCL by hand from $QCL_URL." ;;
esac

[ -x "$QCL" ] || fail "'$QCL' was not built. See the messages above."
ok "QCL $QCL_VERSION is ready in $QCL_PREFIX. Next: ./build.sh"
