# scripts/linux-container/Dockerfile - a clean Ubuntu for checking the Linux
# rows of the Platform notes tables.
#
# WHY: the official ubuntu image is minimal: it has no sudo, curl or
# ca-certificates [1]. The install.sh scripts call sudo and download with
# curl, as they would on a student's fresh Ubuntu, so they are added here.
# build-essential, gnupg, unzip, xz-utils and bzip2 are in the GitHub ubuntu
# runner image and on most desktop installs, so the check starts from the
# same point; where an install.sh needs more, it must say so.
# A normal user with passwordless sudo is used instead of root so that the
# scripts take the same path a student's machine takes.
# The tag is fixed (24.04) because tags can move [2].
#
# [1] https://hub.docker.com/_/ubuntu
# [2] https://docs.docker.com/build/building/best-practices/
FROM ubuntu:24.04

# update and install in one RUN, then remove the package lists, as the
# Docker build guide advises [2]. xvfb gives desktop apps a virtual display.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        sudo curl ca-certificates git xvfb xauth \
        build-essential gnupg unzip xz-utils bzip2 \
    && rm -rf /var/lib/apt/lists/*

# ubuntu:24.04 already has a user "ubuntu" (UID 1000); give it sudo.
RUN echo 'ubuntu ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/ubuntu \
    && chmod 0440 /etc/sudoers.d/ubuntu
USER ubuntu
WORKDIR /home/ubuntu
