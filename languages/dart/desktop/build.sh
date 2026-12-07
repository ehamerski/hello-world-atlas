#!/bin/sh
# build.sh - Flutter desktop app: compile lib/main.dart into a macOS app.
#
# WHAT: 1. flutter pub get: resolves the Dart packages listed in pubspec.yaml
#          (this app uses only the Flutter SDK itself).
#       2. flutter build macos --debug: compiles the Dart code and the Swift
#          runner and packs them into build/macos/Build/Products/Debug/hello_desktop.app.
# WHY:  the operating system runs the .app, not the Dart source. A debug build
#       is used because it is the mode `flutter run` uses and it builds
#       faster than --release.
# HOW:  ./build.sh    (needs ./install.sh to have run once)
#
# Output: build/ (git-ignored, about 300 MB).
# Platforms: macOS Intel is verified on the dev machine. Other platforms are
# NOT verified: see README.md, Platform notes.
# Sources: https://docs.flutter.dev/platform-integration/macos/building

set -eu

# Go to this script's folder, so the relative paths below work from anywhere.
cd -- "$(dirname -- "$0")"
# Shared helpers: step, explain, ok, fail, require_cmd.
# shellcheck source=../../../scripts/common.sh
. ../../../scripts/common.sh
# Flutter version, install folder and PATH.
# shellcheck source=./flutter-env.sh
. ./flutter-env.sh

require_cmd flutter "The Flutter SDK is missing. Run ./install.sh first."

step "1/2 Resolve the Dart packages"
explain "WHY: 'flutter pub get' reads pubspec.yaml and writes pubspec.lock, which pins each package version."
flutter pub get

step "2/2 Build the macOS app"
explain "WHY: flutter build macos calls xcodebuild to compile the runner and bundle the Flutter engine with the Dart code."
flutter build macos --debug
ok "App written to build/macos/Build/Products/Debug/$APP_NAME.app. Next: ./run.sh"
