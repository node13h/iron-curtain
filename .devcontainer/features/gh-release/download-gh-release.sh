#!/usr/bin/env bash
#
# Usage: download-gh-release <repository-url> <pin> <asset> <output>
#
# Downloads <repository-url>/releases/download/<tag>/<asset> to <output> and
# verifies it against the checksum if given. The asset is not unpacked or
# installed; that is left to the caller.
# <pin> has the form <tag>[@sha256:<checksum>]; without a checksum, the
# download is left unverified (with a warning).

set -euo pipefail

if [[ $# -ne 4 ]]; then
    printf 'Usage: %s <repository-url> <pin> <asset> <output>\n' "$0" >&2
    exit 2
fi

REPOSITORY_URL="${1%/}"
PIN="$2"
ASSET="$3"
OUTPUT="$4"

if [[ ! "$PIN" =~ ^([^@[:space:]]+)(@sha256:([0-9a-f]{64}))?$ ]]; then
    printf 'Invalid version %s for %s, expected <tag>[@sha256:<checksum>]\n' "$PIN" "$ASSET" >&2
    exit 1
fi
TAG="${BASH_REMATCH[1]}"
SHA256="${BASH_REMATCH[3]}"

# Download next to the output and only move it into place once verified, so
# a failed verification never leaves an untrusted file at <output>.
PARTIAL=$(mktemp "${OUTPUT}.XXXXXX")
trap 'rm -f "$PARTIAL"' EXIT

curl -Lfs "${REPOSITORY_URL}/releases/download/${TAG}/${ASSET}" -o "$PARTIAL"
if [[ -n "$SHA256" ]]; then
    echo "${SHA256}  ${PARTIAL}" | sha256sum --check --strict -
else
    printf 'WARNING: no checksum given for %s %s, skipping verification\n' "$ASSET" "$TAG" >&2
fi
mv -f "$PARTIAL" "$OUTPUT"
