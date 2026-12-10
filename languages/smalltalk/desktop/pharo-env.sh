# shellcheck shell=sh disable=SC2034  # sourced: install.sh and run.sh use these
# pharo-env.sh — shared Pharo 14 variables for desktop/ and web/.
# Source this after cd-ing to the category directory (desktop/ or web/).
#
# WHAT: sets PHARO_VERSION, PHARO_CACHE, the launcher and image paths, and the
#       download URLs and digests that install.sh and run.sh use. Keeping them
#       here means only one place changes when upgrading Pharo.
# HOW:  . ./pharo-env.sh      (from install.sh or run.sh, after cd to category)

# PHARO_VERSION: 140 = Pharo 14.0 (folder name on files.pharo.org).
# Source: https://files.pharo.org/get-files/140/
PHARO_VERSION=140

# PHARO_CACHE: shared cache for VM + image, one level up from each category.
# Desktop and web share it; downloading twice wastes time and bandwidth.
# $(dirname "$0") is the category directory (desktop/ or web/), so ".." is
# the smalltalk/ language directory.
PHARO_CACHE="$(cd "$(dirname "$0")/.." && pwd)/.cache/pharo14"

# After install.sh runs, the cache contains:
#   Pharo.image — the Pharo 14.0 image
#   pharo       — headless launcher (scripting, server, --verify)
#   pharo-ui    — UI launcher (Morphic GUI, interactive)
#   pharo-vm/   — the platform-specific virtual machine
#   Pharo.changes and Pharo14.0-64bit-*.sources — the image's change log and source code

PHARO_HEADLESS="$PHARO_CACHE/pharo"
PHARO_UI="$PHARO_CACHE/pharo-ui"
PHARO_IMAGE="$PHARO_CACHE/Pharo.image"

# The files install.sh downloads from files.pharo.org, and their SHA-256 digests.
# The image is a fixed build (789, commit e649a7f87c). The VM ZIPs are fixed builds too:
# Pharo VM v10.3.13 (commit b3d41c1) from the VM archive, whose file names carry the
# version and commit and never change. (The "stable" ZIPs that get.pharo.org downloads
# keep their names but change content when Pharo publishes a new VM, so a digest
# pinned to them stops matching.) Each digest was computed with "sha256sum" or
# "shasum -a 256" on the file downloaded from the URL below on 2026-12-09 (Pharo
# publishes no checksums). If a download no longer matches, install.sh stops;
# check the new file, then update its value here.
# Sources: https://files.pharo.org/image/140/ and
#          https://files.pharo.org/vm/pharo-spur64-headless/
# "%2B" is the "+" of the version name, written as URL escape.
PHARO_FILES=https://files.pharo.org
PHARO_IMAGE_ZIP=image/140/Pharo14.0-SNAPSHOT.build.789.sha.e649a7f87c.arch.64bit.zip
PHARO_IMAGE_SHA256=b01b0fb445cef02ab091d254514ae65402b2efd46e5111cf7b839a1efff9a0dc
PHARO_VM_ARCHIVE=vm/pharo-spur64-headless
PHARO_VM_ZIP_DARWIN_X86_64=Darwin-x86_64/PharoVM-v10.3.13%2B0.b3d41c1ad-Darwin-x86_64-bin.zip
PHARO_VM_SHA256_DARWIN_X86_64=ee553abbd50d4de0cf8b4530e23661e1dd27d7cdc385276bd44a590533b34c60
PHARO_VM_ZIP_DARWIN_ARM64=Darwin-arm64/PharoVM-v10.3.13%2B0.b3d41c1ad-Darwin-arm64-bin.zip
PHARO_VM_SHA256_DARWIN_ARM64=0f4105b013af6cbf022287538ac9e55ad8bd3930ba1cc06fc5f94957de03c1d3
PHARO_VM_ZIP_LINUX_X86_64=Linux-x86_64/PharoVM-v10.3.13%2B0.b3d41c1-Linux-x86_64-bin.zip
PHARO_VM_SHA256_LINUX_X86_64=71d5ee39d749a44908fd52f8491a3829484c7049e3fc0e5120547bf003f208bc
PHARO_VM_ZIP_WINDOWS_X86_64=Windows-x86_64/PharoVM-v10.3.13%2B0.b3d41c1ad-Windows-x86_64-bin.zip
PHARO_VM_SHA256_WINDOWS_X86_64=bb2a54e281d795d760c38ccf7af20f34c0d9c3c4bd85901a9e72bb914be35c47
