#!/usr/bin/env bash
# Points Casks/champ.rb at the latest CHAMP release: version plus the SHA-256
# of both DMGs, read from the digests GitHub records for the release assets.
# Prints the new version when the cask changed, nothing when it was current.
set -euo pipefail

cask="Casks/champ.rb"
api="repos/thirawat27/CHAMP/releases/latest"
version="$(gh api "$api" --jq '.tag_name | ltrimstr("v")')"
current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
[ -n "$version" ] || { echo "::error::No latest CHAMP release" >&2; exit 1; }
[ "$version" != "$current" ] || exit 0

digest() {
  local name="CHAMP_${version}_macOS_$1.dmg" value
  value="$(gh api "$api" --jq ".assets[] | select(.name == \"$name\") | .digest // empty")"
  value="${value#sha256:}"
  if [ -z "$value" ]; then
    curl -fsSL "https://github.com/thirawat27/CHAMP/releases/download/v${version}/${name}" -o asset.dmg
    value="$(shasum -a 256 asset.dmg | cut -d' ' -f1)"
    rm -f asset.dmg
  fi
  [[ "$value" =~ ^[0-9a-f]{64}$ ]] || { echo "::error::No SHA-256 for $name" >&2; exit 1; }
  printf '%s' "$value"
}

arm="$(digest Apple-Silicon)"
intel="$(digest Intel)"

sed -i.bak \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 arm:   \"[0-9a-f]*\",$/  sha256 arm:   \"${arm}\",/" \
  -e "s/^         intel: \"[0-9a-f]*\"$/         intel: \"${intel}\"/" \
  "$cask"
rm -f "$cask.bak"
grep -q "\"${arm}\"" "$cask" && grep -q "\"${intel}\"" "$cask" || { echo "::error::Cask was not rewritten" >&2; exit 1; }
echo "$version"
