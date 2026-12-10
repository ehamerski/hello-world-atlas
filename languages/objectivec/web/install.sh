#!/bin/sh
# install.sh - Objective-C web: check (and install) the toolchain
#
# WHAT: checks that clang and a Foundation library are available and, on Linux and
#       Windows, offers to install them.
# WHY:  server.m uses Foundation (NSString, NSLog). On macOS, clang and Foundation
#       come with the Xcode Command Line Tools. On Linux, apt installs clang and
#       GNUstep's Foundation (libgnustep-base-dev). On Windows, MSYS2's clang64
#       packages (clang, libobjc2, gnustep-base) provide both. See ../gnustep-env.sh.
#
# Platforms: macOS Intel (verified on the dev machine); Linux (apt) and Windows
# (Git Bash with MSYS2) install the packages named above.

set -eu

cd -- "$(dirname -- "$0")"
. ../../../scripts/common.sh
. ../gnustep-env.sh

step "1/2 Check the compiler and Foundation"
explain "WHY: server.m is compiled by clang and needs Foundation's headers and library."
if objc_have_foundation; then
    ok "clang and Foundation are available."
else
    warn "clang or Foundation is missing."
    install_objc_toolchain || exit 1
fi

step "2/2 Check that the compiler accepts Objective-C"
explain "WHY: a one-line class proves the Objective-C front end and Foundation headers work."
printf '#import <Foundation/Foundation.h>\n@interface A : NSObject @end\n@implementation A @end\n' > "${TMPDIR:-/tmp}/objc-check.$$.m"
# shellcheck disable=SC2086  # the flag lists are meant to split into arguments
if ! "$OBJC_CC" $OBJC_CFLAGS -fsyntax-only "${TMPDIR:-/tmp}/objc-check.$$.m"; then
    rm -f "${TMPDIR:-/tmp}/objc-check.$$.m"
    fail "clang cannot compile Objective-C with Foundation. See the messages above."
fi
rm -f "${TMPDIR:-/tmp}/objc-check.$$.m"
ok "Objective-C with Foundation works. Next: ./build.sh"
