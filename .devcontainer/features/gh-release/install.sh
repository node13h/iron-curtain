#!/usr/bin/env bash

set -euo pipefail

# shellcheck disable=SC1007
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)

install -D -m 0755 "${SCRIPT_DIR%/}/download-gh-release.sh" /usr/local/libexec/download-gh-release
