#!/bin/sh
# build.sh — Objective-C web: compile the HTTP server
#
# WHAT: runs clang to compile server.m into a binary called server.
# WHY:  Objective-C is compiled to native machine code. On macOS, the
#       -framework Foundation flag links Foundation (NSString, NSLog).
#       On Linux, GNUstep provides compatible Foundation headers and runtime.
# HOW:  ./build.sh
#
# References:
#   Clang user manual: https://clang.llvm.org/docs/UsersManual.html
#   Foundation:        https://developer.apple.com/documentation/foundation
#   GNUstep:           https://www.gnustep.org/

set -eu

cd -- "$(dirname -- "$0")"
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
. ../gnustep-env.sh

require_cmd "$OBJC_CC" "Clang compiles Objective-C. On macOS: xcode-select --install"

step "Compile server.m"
explain "WHY: clang compiles Objective-C source to a native executable."

# OBJC_CC, OBJC_CFLAGS and OBJC_LIBS come from ../gnustep-env.sh (Apple's Foundation on
# macOS, GNUstep on Linux and Windows). The lists are meant to split into arguments.
# shellcheck disable=SC2086
"$OBJC_CC" $OBJC_CFLAGS server.m -o server $OBJC_LIBS

ok "Built → server"
