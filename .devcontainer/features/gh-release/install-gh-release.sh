#!/usr/bin/env bash
#
# Usage: install-gh-release <repository-url> <pin> <asset> <binary>
#
# Downloads <repository-url>/releases/download/<tag>/<asset>, verifies it
# against the checksum if given, and installs it as /usr/local/bin/<binary>.
# <pin> has the form <tag>[@sha256:<checksum>]; without a checksum, the
# download is installed unverified (with a warning).

set -euxo pipefail

if [[ $# -ne 4 ]]; then
    printf 'Usage: %s <repository-url> <pin> <asset> <binary>\n' "$0" >&2
    exit 2
fi

REPOSITORY_URL="${1%/}"
PIN="$2"
ASSET="$3"
BINARY="$4"

if [[ ! "$PIN" =~ ^([^@[:space:]]+)(@sha256:([0-9a-f]{64}))?$ ]]; then
    printf 'Invalid %s version %s, expected <tag>[@sha256:<checksum>]\n' "$BINARY" "$PIN" >&2
    exit 1
fi
TAG="${BASH_REMATCH[1]}"
SHA256="${BASH_REMATCH[3]}"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

curl -Lfs "${REPOSITORY_URL}/releases/download/${TAG}/${ASSET}" -o "${TMPDIR}/${ASSET}"
if [[ -n "$SHA256" ]]; then
    echo "${SHA256}  ${TMPDIR}/${ASSET}" | sha256sum --check --strict -
else
    printf 'WARNING: no checksum given for %s %s, skipping verification\n' "$BINARY" "$TAG" >&2
fi
install -m 0755 "${TMPDIR}/${ASSET}" "/usr/local/bin/${BINARY}"
