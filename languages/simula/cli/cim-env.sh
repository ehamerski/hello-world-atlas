# shellcheck shell=sh
# cim-env.sh - Simula cli: where GNU Cim is, shared by install.sh and
#              build.sh (sourced, not run: it only sets variables)
#
# WHAT: sets CIM_VERSION, CIM_SHA256, CIM_URL, CIM_PREFIX and CIM (the
#       compiler program, $CIM_PREFIX/bin/cim).
# WHY:  GNU Cim is a Simula 67 compiler that translates Simula to C and
#       then calls the C compiler (see README.md, "Why this toolchain").
#       It is GNU software under GPL-2.0, so its source tarball is on
#       the GNU server, and install.sh builds it on your computer into a
#       folder in your home directory (no sudo needed).
#
# CIM_SHA256 is the SHA-256 digest of cim-5.1.tar.gz from
# https://ftp.gnu.org/gnu/cim/ . The file downloaded on the development
# machine (2026-11-02) had this digest. Its GPG signature is also good with the
# maintainer's key in the GNU keyring (https://ftp.gnu.org/gnu/gnu-keyring.gpg).

# shellcheck disable=SC2034  # the SHA256 value is used by install.sh
CIM_VERSION=5.1
CIM_SHA256=b90717b66ec400503bdd69e537e8b7f3e8a9d106c3ba9a08a04ae57369a069a9
CIM_URL=https://ftp.gnu.org/gnu/cim/cim-$CIM_VERSION.tar.gz
# Override with: CIM_PREFIX=/some/dir ./install.sh (and the same for build.sh)
CIM_PREFIX=${CIM_PREFIX:-$HOME/.local/cim-$CIM_VERSION}
CIM=$CIM_PREFIX/bin/cim
export CIM_PREFIX
# On Windows, Cim is built with MSYS2's compiler and needs MSYS2's runtime DLL
# (msys-2.0.dll) and gcc, which cim calls to compile the generated C. Git Bash's own
# tools stay first on PATH; the MSYS2 folder goes last.
if [ "${TF_OS:-}" = windows ]; then
    PATH="$PATH:/c/msys64/usr/bin"
    export PATH
    # cim writes the absolute path of cim.h into every generated hello.c, and the gcc that
    # compiles it is a native Windows program that cannot open "/c/Users/..." (an MSYS-style
    # path). cygpath -m gives the C:/Users/... form that Git Bash, MSYS2 and native gcc all open.
    CIM_PREFIX=$(cygpath -m "$CIM_PREFIX")
    CIM=$CIM_PREFIX/bin/cim
    export CIM_PREFIX
fi
