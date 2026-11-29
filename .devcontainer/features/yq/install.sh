#!/usr/bin/env bash

set -euxo pipefail

# Feature option values are exposed as upper-cased environment variables.
# Versions have the form <tag>[@sha256:<checksum>].
ARCH=$(arch)
case "$ARCH" in
    aarch64)
        YQ_ARCH=arm64
        PIN="${YQARM64VERSION:?}"
        ;;
    x86_64)
        YQ_ARCH=amd64
        PIN="${YQAMD64VERSION:?}"
        ;;
    *)
        printf 'Unsupported architecture %s\n' "$ARCH" >&2
        exit 1
        ;;
esac

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# Provided by the ./features/gh-release feature.
/usr/local/libexec/download-gh-release "${YQREPOSITORYURL:?}" "$PIN" "yq_linux_${YQ_ARCH}" "$TMPDIR/yq"
install -m 0755 "$TMPDIR/yq" /usr/local/bin/yq
