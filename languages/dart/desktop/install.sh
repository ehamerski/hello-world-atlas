#!/bin/sh
# install.sh - Flutter desktop app: check (and, after you agree, install) the
# Flutter SDK and check the Apple tools that a macOS build needs.
#
# WHAT: 1. Xcode command-line tools and Xcode (checked, never installed here).
#       2. Flutter SDK 3.47.9 in ~/.local/flutter, from the official archive,
#          with its SHA-256 checked first. Nothing is installed without your "y".
# WHY:  build.sh needs the Flutter SDK (it contains the Dart SDK that compiles
#       lib/main.dart) and Xcode, which compiles the macOS runner and links the
#       app. Flutter does not ship Xcode.
#       CocoaPods is NOT needed: Flutter's macOS setup page asks for it only to
#       support plugins that use native macOS code, and this app has none.
# HOW:  ./install.sh      (run once; safe to run again: it skips what exists)
#
# Platforms: macOS Intel is verified on the dev machine. macOS Apple Silicon,
# Linux and Windows are documented in README.md but NOT verified.
# Sources:
#   Flutter install: https://docs.flutter.dev/install
#   macOS setup:     https://docs.flutter.dev/platform-integration/macos/setup

set -eu

# Go to this script's folder, so every relative path below works from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step, explain, ok, warn, fail, confirm, has_cmd, require_cmd, TF_OS.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# Version, checksum and folders. Sourced so that every script agrees.
# shellcheck source=./flutter-env.sh
. ./flutter-env.sh

# sha256_of FILE - print the SHA-256 digest of FILE. macOS ships `shasum`;
# Linux and Git Bash ship `sha256sum`. Both print the digest first.
sha256_of() {
    if has_cmd shasum; then
        shasum -a 256 "$1" | cut -d ' ' -f 1
    else
        sha256sum "$1" | cut -d ' ' -f 1
    fi
}

# fetch_verified URL SHA256 FILE - download URL to FILE, but keep it only if
# its SHA-256 equals the pinned value. A mismatch deletes the download, so a
# changed or tampered file is never unpacked.
fetch_verified() {
    tf_url=$1; tf_want=$2; tf_file=$3
    if [ -f "$tf_file" ] && [ "$(sha256_of "$tf_file")" = "$tf_want" ]; then
        ok "Already downloaded and checked: $(basename "$tf_file")"
        return 0
    fi
    require_cmd curl "curl downloads the official archive."
    mkdir -p "$(dirname "$tf_file")"
    explain "Downloading $tf_url"
    # -f: fail on HTTP errors; -L: follow the redirect to the CDN; --retry: retry network errors.
    curl -fL --retry 3 -o "$tf_file.part" "$tf_url"
    tf_got=$(sha256_of "$tf_file.part")
    if [ "$tf_got" != "$tf_want" ]; then
        rm -f "$tf_file.part"
        fail "Checksum mismatch for $(basename "$tf_file"). Expected $tf_want, got $tf_got. The file was deleted and nothing was installed."
    fi
    mv "$tf_file.part" "$tf_file"
    ok "Checksum matches the pinned SHA-256: $(basename "$tf_file")"
}

# Archives are kept here, outside the repository, so re-running is cheap.
CACHE_DIR="$HOME/.cache/hello-flutter"

# ------------------------------------------------------------------ Xcode ---
step "1/2 Check Xcode (needed to compile the macOS app)"
explain "WHY: 'flutter build macos' runs xcodebuild, which compiles the Swift runner and links the app."
if [ "$TF_OS" = macos-intel ] || [ "$TF_OS" = macos-arm ]; then
    require_cmd xcodebuild "Install Xcode from the App Store, then run: sudo xcodebuild -runFirstLaunch"
    ok "Xcode found: $(xcodebuild -version | head -n 1)"
else
    warn "This implementation builds a macOS app, so it needs macOS. Other systems: see README.md, Platform notes."
fi

# ---------------------------------------------------------------- Flutter ---
step "2/2 Flutter SDK $FLUTTER_VERSION"
explain "WHY: the Flutter SDK contains the 'flutter' tool and the Dart SDK. build.sh uses both."
if [ -x "$FLUTTER_HOME/bin/flutter" ] && "$FLUTTER_HOME/bin/flutter" --version 2>/dev/null | grep -q "Flutter $FLUTTER_VERSION "; then
    ok "Flutter $FLUTTER_VERSION found in $FLUTTER_HOME"
else
    if [ "$TF_OS" != macos-intel ]; then
        fail "Automatic install is verified only on macOS Intel. Install Flutter $FLUTTER_VERSION by hand (see README.md, Platform notes), then re-run."
    fi
    warn "Flutter $FLUTTER_VERSION is not installed in $FLUTTER_HOME."
    if confirm "Download Flutter $FLUTTER_VERSION (about 2.3 GB) and unpack it into $HOME/.local?"; then
        fetch_verified "$FLUTTER_URL" "$FLUTTER_SHA256" "$CACHE_DIR/$FLUTTER_ARCHIVE"
        require_cmd unzip "unzip unpacks the Flutter archive (it ships with macOS)."
        # The archive has one top-level folder, flutter/, so unpacking into
        # ~/.local creates ~/.local/flutter.
        mkdir -p "$HOME/.local"
        unzip -q "$CACHE_DIR/$FLUTTER_ARCHIVE" -d "$HOME/.local"
        ok "Flutter unpacked to $FLUTTER_HOME"
    else
        warn "Skipped. Install Flutter $FLUTTER_VERSION yourself, then re-run this script."
        exit 1
    fi
fi
# Flutter writes its own first-run files into ~/.flutter/ on first use.
"$FLUTTER_HOME/bin/flutter" --version | head -n 1

ok "Everything is in place. Next: ./build.sh, then ./run.sh"
