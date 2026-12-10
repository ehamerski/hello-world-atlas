# shellcheck shell=sh
# dart-env.sh - Dart web: where a downloaded Dart SDK is (sourced, not run: it only sets
#               variables and PATH)
#
# WHAT: on Windows, sets DART_VERSION, DART_ARCHIVE, DART_URL, DART_SHA256 and DART_HOME
#       (where install.sh unpacks the official SDK zip) and puts $DART_HOME/bin on PATH
#       when it is installed. Elsewhere it sets nothing: Homebrew and the APT repository
#       put dart on PATH.
# WHY:  Git for Windows has no package manager, and winget is a PowerShell tool, so the
#       official zip from the Dart team is downloaded into your home folder: no installer,
#       no admin rights. The scripts find the same dart every time, whatever your PATH is.
#
# DART_SHA256 is the digest that the Dart team publishes next to the zip, in
# https://storage.googleapis.com/dart-archive/channels/stable/release/3.13.7/sdk/dartsdk-windows-x64-release.zip.sha256sum
# (read on 2026-12-08). 3.13.7 is the version the macOS Intel check used.

# shellcheck disable=SC2034  # DART_* are used by install.sh
DART_VERSION=3.13.7
DART_ARCHIVE=
DART_URL=
DART_SHA256=
DART_HOME=${DART_HOME:-$HOME/.local/dart-sdk-$DART_VERSION}
if [ "${TF_OS:-}" = windows ]; then
    DART_ARCHIVE=dartsdk-windows-x64-release.zip
    DART_URL=https://storage.googleapis.com/dart-archive/channels/stable/release/$DART_VERSION/sdk/$DART_ARCHIVE
    DART_SHA256=3b31d9f90b27861f29842d378f39f98ce9e60910042334f950ef5702f174fb81
    if [ -x "$DART_HOME/bin/dart.exe" ]; then
        PATH=$DART_HOME/bin:$PATH
        export PATH
    fi
fi
