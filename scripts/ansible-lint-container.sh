#!/usr/bin/env bash
set -euo pipefail
# Runs ansible-lint in a container to avoid local Python dependency conflicts.
# Requires Docker to be installed and the current user able to run docker.

WORKDIR="$(pwd)"
IMAGE="cytopia/ansible-lint:6.11.0"

echo "Running ansible-lint in Docker (image: ${IMAGE}) against: ${WORKDIR}/ansible/playbooks"

docker run --rm -v "${WORKDIR}":/work -w /work ${IMAGE} ansible-lint ansible/playbooks || true

exit 0
