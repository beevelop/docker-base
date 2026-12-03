#!/usr/bin/env bash
set -euo pipefail

version=1.30.0
checksum=bd8d24896d2aa0f9e01d25830ac53cfd416a3254f8fbfce2cb10bcd7a1afe152
scout_dir=$(mktemp -d)
trap 'rm -rf -- "$scout_dir"' EXIT

archive="docker-scout_${version}_linux_amd64.tar.gz"
# Use the release URL to avoid the action's unauthenticated asset API request.
curl --fail --silent --show-error --location --retry 3 --proto '=https' \
    "https://github.com/docker/scout-cli/releases/download/v${version}/${archive}" \
    --output "$scout_dir/$archive"
printf '%s  %s\n' "$checksum" "$scout_dir/$archive" | sha256sum --check
tar -xzf "$scout_dir/$archive" -C "$scout_dir" docker-scout
"$scout_dir/docker-scout" "$@"
