# shellcheck shell=sh disable=SC2034  # sourced: install.sh, build.sh and run.sh use these
# flutter-env.sh - the Flutter version, checksum and folder shared by
# install.sh, build.sh and run.sh. It is SOURCED, not run.
#
# WHAT: sets the Flutter SDK version, the SHA-256 checksum of its official
#       archive, and where the SDK is unpacked.
# WHY:  the three scripts must agree on the same version. A pinned version with
#       a checksum installs the same bytes on every machine, and a changed
#       download stops the install
#       (https://github.com/ossf/scorecard/blob/main/docs/checks.md#pinned-dependencies).
#       The values match ../mobile-flutter/flutter-env.sh on purpose, so both
#       Flutter folders share one SDK in ~/.local/flutter. This folder keeps its
#       own copy because each folder must work alone when downloaded as a ZIP.
# SOURCES: Flutter release index (macOS):
#          https://storage.googleapis.com/flutter_infra_release/releases/releases_macos.json

FLUTTER_VERSION=3.47.9
# Official archive for macOS on Intel (x86_64).
FLUTTER_ARCHIVE=flutter_macos_${FLUTTER_VERSION}-stable.zip
FLUTTER_URL=https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/${FLUTTER_ARCHIVE}
FLUTTER_SHA256=0dc38b4038a0b002a6258696a5b327a58473c175c9e334b9f329ef7d79a4fdcd

# Kept in ~/.local, outside the repository, so `git clean` never deletes a
# multi-gigabyte toolchain.
FLUTTER_HOME="$HOME/.local/flutter"

# Name of the compiled macOS app and its executable, from pubspec.yaml
# (name: hello_desktop) and macos/Runner/Configs/AppInfo.xcconfig (PRODUCT_NAME).
APP_NAME=hello_desktop

# Put the Flutter tool on PATH for this shell only.
PATH="$FLUTTER_HOME/bin:$PATH"
export PATH

# Do not send usage data from the Flutter tool during these scripts. The SDK
# reads this variable in packages/flutter_tools/lib/src/reporting/unified_analytics.dart.
FLUTTER_SUPPRESS_ANALYTICS=true
export FLUTTER_SUPPRESS_ANALYTICS
