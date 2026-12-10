# shellcheck shell=sh disable=SC2034  # sourced: install.sh and run.sh use these
# gst-env.sh - GNU Smalltalk version, source digest and install folder, shared by
# install.sh and run.sh (sourced, not run).
#
# WHAT: Linux and Windows have no package of GNU Smalltalk that works today
#       (Ubuntu 24.04's apt has no gnu-smalltalk; MSYS2 has none either), so
#       install.sh builds the official 3.2.5 source release into $GST_PREFIX.
#       That is the version the Homebrew package on macOS also installs.
# Source: https://ftp.gnu.org/gnu/smalltalk/ (smalltalk-3.2.5.tar.xz; the GNU
#         project also publishes a .sig signature). The SHA-256 digest below was
#         computed with "shasum -a 256" on the downloaded file on 2026-12-09.
GST_VERSION=3.2.5
GST_URL=https://ftp.gnu.org/gnu/smalltalk/smalltalk-$GST_VERSION.tar.xz
GST_SHA256=819a15f7ba8a1b55f5f60b9c9a58badd6f6153b3f987b70e7b167e7755d65acc
GST_PREFIX=${GST_PREFIX:-$HOME/.local/gst-$GST_VERSION}
# After a source build, gst is in $GST_PREFIX/bin. It goes last on PATH, so a
# gst installed by a package manager still wins. On Windows the MSYS2 runtime
# DLL (msys-2.0.dll) that the built gst needs is in C:\msys64\usr\bin.
PATH="$PATH:$GST_PREFIX/bin"
if [ "${TF_OS:-}" = windows ]; then
    PATH="$PATH:/c/msys64/usr/bin"
fi
export PATH
