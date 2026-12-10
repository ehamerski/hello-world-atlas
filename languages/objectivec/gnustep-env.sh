# shellcheck shell=sh disable=SC2034  # sourced: build.sh and install.sh use these
# gnustep-env.sh - sourced by the install.sh and build.sh of cli and web
# (not run on its own)
#
# WHAT: sets OBJC_CC (the compiler), OBJC_CFLAGS and OBJC_LIBS for the current
#       system, and PATH on Windows.
# WHY:  Objective-C code that uses Foundation (NSString, NSLog) needs a Foundation
#       library. On macOS it is Apple's framework. On Linux and Windows it is GNUstep's
#       free implementation, which has other header and library locations and its own
#       Objective-C runtime:
#   macOS    clang -framework Foundation (Apple's runtime; Xcode Command Line Tools).
#   Linux    apt's libgnustep-base-dev is built for the GCC Objective-C runtime
#            (libobjc, from the libobjc-*-dev package). clang can compile for it with
#            -fobjc-runtime=gcc. That runtime has no ARC, so these files do not use
#            ARC: the programs make no objects that need manual release.
#            Foundation.h includes <objc/objc.h>, which lives in GCC's private include
#            folder, so that folder is added with -I.
#   Windows  MSYS2's clang64 packages (clang, gnustep-base, libobjc2). libobjc2 is the
#            GNUstep runtime, with ARC. Winsock (-lws2_32) is added for web/server.m.
# Sources:
#   https://packages.msys2.org/packages/mingw-w64-clang-x86_64-gnustep-base
#   https://packages.msys2.org/packages/mingw-w64-clang-x86_64-libobjc2
#   https://clang.llvm.org/docs/AutomaticReferenceCounting.html#runtime-support  (ARC needs a runtime that supports it)
#   http://wiki.gnustep.org/index.php/Installation  (GNUstep install overview)

# objc_env - set the variables above for this system. A function, so that install.sh
# can call it again after it installed the packages (the Linux include folder is
# looked up on disk).
objc_env() {
    OBJC_RUNPATH=
    case "${TF_OS:-}" in
        linux)
            OBJC_CC=clang
            # The folder with GCC's objc/objc.h; the glob finds the version installed.
            objc_gcc_inc=
            for objc_d in /usr/lib/gcc/*/*/include; do
                [ -f "$objc_d/objc/objc.h" ] && objc_gcc_inc=$objc_d
            done
            # The GNUstep headers are in /usr/include/GNUstep on older Debian/Ubuntu
            # and in /usr/include/<arch>-linux-gnu/GNUstep since the multiarch
            # packaging (Ubuntu 26.04); the glob finds whichever exists.
            objc_gs_inc=/usr/include/GNUstep
            for objc_d in /usr/include/*-linux-gnu/GNUstep; do
                [ -f "$objc_d/Foundation/Foundation.h" ] && objc_gs_inc=$objc_d
            done
            OBJC_CFLAGS="-I$objc_gs_inc -I$objc_gcc_inc -fconstant-string-class=NSConstantString -fobjc-runtime=gcc -fobjc-exceptions"
            OBJC_LIBS="-lgnustep-base -lobjc" ;;
        windows)
            OBJC_CC=/c/msys64/clang64/bin/clang.exe
            OBJC_CFLAGS="-fobjc-runtime=gnustep-2.0 -fobjc-arc -fblocks -fobjc-exceptions -fconstant-string-class=NSConstantString"
            OBJC_LIBS="-lgnustep-base -lobjc -lws2_32"
            # The programs load the GNUstep DLLs from MSYS2's clang64 folder; it goes last
            # on PATH so Git Bash's own tools keep winning.
            PATH="$PATH:/c/msys64/clang64/bin"
            export PATH
            # While the built program runs, the clang64 folder must come FIRST: Git for
            # Windows ships DLLs with the same names (libcurl, libxml2, ...) but other
            # versions, and Windows loads the first one on PATH. A wrong one makes the
            # program fail to start (Git Bash reports exit 127). Only the program gets
            # this PATH; the scripts keep Git Bash's own tools first.
            OBJC_RUNPATH=/c/msys64/clang64/bin: ;;
        *)
            OBJC_CC=clang
            OBJC_CFLAGS="-fobjc-arc"
            OBJC_LIBS="-framework Foundation" ;;
    esac
}
objc_env

# objc_have_foundation - true when the compiler and a Foundation library are installed.
objc_have_foundation() {
    case "${TF_OS:-}" in
        linux)   has_cmd clang && [ -f "$objc_gs_inc/Foundation/Foundation.h" ] && [ -n "$objc_gcc_inc" ] ;;
        windows) [ -x /c/msys64/clang64/bin/clang.exe ] && [ -f /c/msys64/clang64/include/Foundation/Foundation.h ] ;;
        *)       has_cmd clang && printf '@interface A @end\n@implementation A @end\n' \
                     | clang -x objective-c -fsyntax-only - 2>/dev/null ;;
    esac
}

# install_objc_toolchain - install clang and GNUstep Foundation (Linux, Windows only).
install_objc_toolchain() {
    case "${TF_OS:-}" in
        linux)
            install_pkg "clang and GNUstep Foundation (apt)" \
                sudo apt-get install -y clang libgnustep-base-dev ;;
        windows)
            [ -x /c/msys64/usr/bin/bash.exe ] \
                || fail "MSYS2 was not found in C:\\msys64. Install it from https://www.msys2.org/ first."
            install_pkg "clang and GNUstep (MSYS2 clang64 packages)" /c/msys64/usr/bin/bash.exe -lc \
                "pacman -Sy --noconfirm --needed mingw-w64-clang-x86_64-clang mingw-w64-clang-x86_64-lld mingw-w64-clang-x86_64-libobjc2 mingw-w64-clang-x86_64-gnustep-base mingw-w64-clang-x86_64-gnustep-make" ;;
        *)
            explain "Install Xcode Command Line Tools: xcode-select --install"
            return 1 ;;
    esac
    objc_env
}
