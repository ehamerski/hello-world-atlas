# shellcheck shell=sh
# use-swift-windows.sh - sourced by the install.sh, build.sh and run.sh of cli and web
# (not run on its own)
#
# WHAT: on Windows, finds the official Swift toolchain and puts it on PATH, and
#       defines install_swift_windows to install it. Elsewhere it does nothing.
# WHY:  the official Windows installer puts Swift in %LocalAppData%\Programs\Swift
#       and sets PATH and SDKROOT for NEW processes only. Each of our scripts is a
#       separate process that started before the install, so each one finds the
#       folders itself. The compiler is in Toolchains\<version>\usr\bin, the
#       runtime DLLs the built program loads are in Runtimes\<version>\usr\bin, and
#       the Windows SDK that swiftc compiles against is in
#       Platforms\<version>\Windows.platform\Developer\SDKs\Windows.sdk.
# HOW:  . ../use-swift-windows.sh   (after . ../../../scripts/common.sh)
#
# The installer needs Visual Studio's C++ build tools and a Windows SDK (it does
# not install them). The GitHub windows-latest image has both.
# Sources:
#   https://www.swift.org/install/windows/manual/   (the dependencies, the install
#                                                    folder %LocalAppData%\Programs\Swift)
#   https://download.swift.org/swift-6.4.3-release/windows10/swift-6.4.3-RELEASE/swift-6.4.3-RELEASE-windows10.exe
#   https://learn.microsoft.com/en-us/windows/win32/msi/command-line-options   (/quiet,
#     the standard switch of the WiX installers that the Swift .exe is built with)

SWIFT_WIN_VERSION=6.4.3
SWIFT_WIN_URL=https://download.swift.org/swift-$SWIFT_WIN_VERSION-release/windows10/swift-$SWIFT_WIN_VERSION-RELEASE/swift-$SWIFT_WIN_VERSION-RELEASE-windows10.exe
# SHA-256 of that file, computed with "shasum -a 256" on 2026-12-09 (Swift publishes
# a signature, not a digest; this script checks the digest only).
SWIFT_WIN_SHA256=a4f1369833f77de28dbac998c8debe1c1d6044410dc6380238ae61a0d7ce5f77

# swift_windows_path - add the installed Swift folders to PATH and set SDKROOT.
# Does nothing when Swift is not installed yet.
swift_windows_path() {
    [ -n "${LOCALAPPDATA:-}" ] || return 0
    sw_root=$(cygpath -u "$LOCALAPPDATA")/Programs/Swift
    [ -d "$sw_root/Toolchains" ] || return 0
    # The glob matches one folder per installed version; the last one is the newest.
    for sw_dir in "$sw_root"/Toolchains/*/usr/bin; do sw_tool=$sw_dir; done
    for sw_dir in "$sw_root"/Runtimes/*/usr/bin; do sw_run=$sw_dir; done
    for sw_dir in "$sw_root"/Platforms/*/Windows.platform/Developer/SDKs/Windows.sdk; do sw_sdk=$sw_dir; done
    PATH="$PATH:$sw_tool:$sw_run"
    SDKROOT=$(cygpath -w "$sw_sdk")
    export PATH SDKROOT
}

# install_swift_windows - download the official installer, check its digest and
# run it without a window. About 2 GB; takes several minutes.
install_swift_windows() {
    sw_cache=${TEMP:-/tmp}/hello-world-swift
    sw_exe=$sw_cache/swift-$SWIFT_WIN_VERSION-RELEASE-windows10.exe
    explain "Download the Swift $SWIFT_WIN_VERSION installer (about 2 GB) from download.swift.org,"
    explain "check its SHA-256 digest and run it silently. It installs into %LocalAppData%\\Programs\\Swift."
    confirm "Install Swift $SWIFT_WIN_VERSION now?" \
        || { warn "Skipped. Run ./install.sh again when you are ready."; return 1; }
    has_cmd curl || fail "curl is missing. Install curl, then run ./install.sh again."
    mkdir -p "$sw_cache"
    [ -f "$sw_exe" ] || curl -fL -o "$sw_exe" "$SWIFT_WIN_URL"
    # Git Bash has sha256sum but no shasum.
    echo "$SWIFT_WIN_SHA256  $sw_exe" | sha256sum -c - \
        || fail "Checksum mismatch: delete $sw_exe and retry."
    # Start-Process -Wait returns when the installer is done; -PassThru gives its exit code.
    powershell -NoProfile -Command \
        "\$p = Start-Process -FilePath '$(cygpath -w "$sw_exe")' -ArgumentList '/install','/quiet','/norestart' -Wait -PassThru; exit \$p.ExitCode" \
        || fail "The Swift installer failed. See the messages above."
    swift_windows_path
}

if [ "${TF_OS:-}" = windows ]; then
    swift_windows_path
fi
