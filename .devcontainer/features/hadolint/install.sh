#!/usr/bin/env bash

set -euxo pipefail

# Feature option values are exposed as upper-cased environment variables.
# Versions have the form <tag>[@sha256:<checksum>].
ARCH=$(arch)
case "$ARCH" in
    aarch64)
        HADOLINT_ARCH=arm64
        PIN="${HADOLINTARM64VERSION:?}"
        ;;
    x86_64)
        HADOLINT_ARCH=x86_64
        PIN="${HADOLINTAMD64VERSION:?}"
        ;;
    *)
        printf 'Unsupported architecture %s\n' "$ARCH" >&2
        exit 1
        ;;
esac

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# Provided by the ./features/gh-release feature.
/usr/local/libexec/download-gh-release "${HADOLINTREPOSITORYURL:?}" "$PIN" "hadolint-linux-${HADOLINT_ARCH}" "$TMPDIR/hadolint"
install -m 0755 "$TMPDIR/hadolint" /usr/local/bin/hadolint
