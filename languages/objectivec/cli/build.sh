#!/bin/sh
# build.sh - Objective-C cli: compile the program
#
# WHAT: runs `clang hello.m -o hello -framework Foundation` to produce a
#       native executable.
# WHY:  Objective-C is compiled to native machine code. Clang handles both
#       the C and Objective-C parts of the source. The `-framework Foundation`
#       flag links against Apple's Foundation framework, which provides
#       NSString, NSArray, NSDictionary and other core classes.
#
# On macOS, the executable links dynamically against:
#   - /System/Library/Frameworks/Foundation.framework
#   - /usr/lib/libSystem.B.dylib
#
# References:
#   Clang Objective-C: https://clang.llvm.org/docs/UsersManual.html
#   Foundation: https://developer.apple.com/documentation/foundation

set -eu

cd -- "$(dirname -- "$0")"
. ../../../scripts/common.sh
. ../gnustep-env.sh

step "Compile hello.m"
explain "WHY: clang compiles Objective-C source to a native executable (Foundation comes from Apple or from GNUstep)."
# OBJC_CC, OBJC_CFLAGS and OBJC_LIBS come from ../gnustep-env.sh. The lists are meant
# to split into separate arguments.
# shellcheck disable=SC2086
"$OBJC_CC" $OBJC_CFLAGS hello.m -o hello $OBJC_LIBS

ok "Built → hello"
