#!/usr/bin/env bash
set -euo pipefail
# Run ansible-lint in Docker for pre-commit (so contributors don't need Ansible locally)
WORKDIR="$(pwd)"
IMAGE="cytopia/ansible-lint:6.11.0"

echo "Running ansible-lint (docker) against: ${WORKDIR}/ansible/playbooks"
docker run --rm -v "${WORKDIR}":/work -w /work ${IMAGE} ansible-lint ansible/playbooks || exit 1

exit 0
