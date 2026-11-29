#!/usr/bin/env bash

set -euxo pipefail

install -D -m 0755 "$(dirname "$0")/install-gh-release.sh" /usr/local/libexec/install-gh-release
