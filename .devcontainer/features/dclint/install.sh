#!/usr/bin/env bash

set -euxo pipefail

# Feature option values are exposed as upper-cased environment variables.
# Versions have the form <version>[@sha256:<checksum>].
ARCH=$(arch)
case "$ARCH" in
    aarch64)
        DCLINT_ARCH=arm64
        PIN="${DCLINTARM64VERSION:?}"
        ;;
    x86_64)
        DCLINT_ARCH=amd64
        PIN="${DCLINTAMD64VERSION:?}"
        ;;
    *)
        printf 'Unsupported architecture %s\n' "$ARCH" >&2
        exit 1
        ;;
esac

# Provided by the ./features/gh-release feature.
/usr/local/libexec/install-gh-release "${DCLINTREPOSITORYURL:?}" "$PIN" "dclint-bullseye-${DCLINT_ARCH}" dclint
