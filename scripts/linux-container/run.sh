#!/bin/sh
# scripts/linux-container/run.sh - run verify-all.sh for some folders inside
# a throwaway Ubuntu 24.04 container.
#
# WHAT: builds the image from the Dockerfile next to this file, copies the
#   committed files of HEAD into the container (git archive), and runs
#   scripts/verify-all.sh --install on the folders given.
# WHY:  the development machine is a Mac; Docker gives a real Linux without
#   a second computer or any cost. The container is removed afterwards
#   (docker run --rm [1]), so nothing is left on the host except the logs.
#
# USAGE:
#   scripts/linux-container/run.sh bash/cli ocaml/cli
#   LOG_DIR=/path scripts/linux-container/run.sh dart/cli   # default: .verify-linux
#
# Needs a running Docker daemon (for example `colima start`).
# The container is x86_64 on an Intel Mac; this is the same architecture as
# the GitHub ubuntu-latest runners.
#
# [1] https://docs.docker.com/reference/cli/docker/container/run/

set -eu
cd -- "$(dirname -- "$0")/../.."

IMAGE=tf-ubuntu-check
LOG_DIR=${LOG_DIR:-$PWD/.verify-linux}
mkdir -p "$LOG_DIR"

[ "$#" -gt 0 ] || { echo "usage: $0 <language>/<category> ..." >&2; exit 2; }

docker build -q -t "$IMAGE" scripts/linux-container >/dev/null

# Pack HEAD to a file first, then mount it read-only: the host checkout is
# never written to by the container. The file sits next to the logs, inside
# the home folder, because Colima shares only the home folder with its VM
# (the default $TMPDIR is outside it).
ARCHIVE=$(mktemp "$LOG_DIR/repo.XXXXXX")
trap 'rm -f "$ARCHIVE"' EXIT
git archive HEAD > "$ARCHIVE"

# Xvfb runs under xvfb-run so desktop folders find a display.
docker run --rm \
    -v "$ARCHIVE:/in/repo.tar:ro" \
    -v "$LOG_DIR:/out" \
    "$IMAGE" sh -c '
        mkdir repo && tar -xf /in/repo.tar -C repo && cd repo
        # Fresh image has no apt lists; refresh once, as ci-matrix.yml does.
        sudo apt-get update -q >/dev/null
        status=0
        xvfb-run -a scripts/verify-all.sh --install "$@" || status=$?
        cp -R .verify/. /out/ 2>/dev/null || true
        exit $status
    ' sh "$@"
