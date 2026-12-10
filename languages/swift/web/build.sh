#!/bin/sh
# build.sh - Swift web: build the Vapor server
#
# WHAT: runs `swift build` to compile the Vapor application.
# WHY:  Vapor is a compiled framework; `swift build` downloads dependencies
#       and compiles everything into a native executable.
#
# Platforms: macOS Intel (verified on the dev machine). macOS Apple Silicon,
# Linux and Windows are documented but not verified.

set -eu

cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
. ../use-swift-windows.sh

step "Build the Vapor server"
explain "WHY: 'swift build' resolves dependencies, compiles Vapor and the app."
# On Windows, swift-nio-extras 1.35.4 (target CNIOExtrasZlib, its bundled zlib) includes
# <unistd.h>, which the Windows toolchain does not have, so the build stopped with
# "'unistd.h' file not found". In Sources/CNIOExtrasZlib/include/nioextras-zconf.h that
# include is skipped when CNIOEXTRAS_Z_SOLO is defined. -Xcc passes the definition to
# the C compiler. NIOHTTPCompression compresses memory buffers only.
# The Swift 6.4.3 toolchain ships Clang 21, but the MSVC STL in Visual Studio 18 stops with
# "STL1000: Unexpected compiler version, expected Clang 22 or newer" when it compiles
# swift-nio-ssl's C++ files. The STL's own opt-out macro _ALLOW_COMPILER_AND_STL_VERSION_MISMATCH
# (yvals_core.h in https://github.com/microsoft/STL) turns that version check off.
if [ "${TF_OS:-}" = windows ]; then
    swift build -Xcc -DCNIOEXTRAS_Z_SOLO -Xcc -D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH
else
    swift build
fi

ok "Built → .build/debug/App"
