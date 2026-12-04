#!/usr/bin/env bash
# Moves a formula that has one download per platform (url inside on_arm / on_intel blocks) to a
# new upstream version. `brew bump-formula-pr` only finds a single top-level url, so
# update.yml falls back to this: in every `url` line the old version becomes the new one, and
# the `sha256` line right after it gets the checksum of the file at that new URL.
#
# usage: bump-urls.sh <formula.rb> <old version> <new version>
set -euo pipefail

file=$1
old=$2
new=$3
tmp="$(mktemp)"
pending=""

while IFS= read -r line; do
  if [[ $line =~ ^([[:space:]]*url[[:space:]]+\")([^\"]+)(\".*)$ ]]; then
    url="${BASH_REMATCH[2]//$old/$new}"
    printf '%s%s%s\n' "${BASH_REMATCH[1]}" "$url" "${BASH_REMATCH[3]}"
    pending="$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)"
  elif [[ -n $pending && $line =~ ^([[:space:]]*sha256[[:space:]]+\")[0-9a-f]+(\".*)$ ]]; then
    printf '%s%s%s\n' "${BASH_REMATCH[1]}" "$pending" "${BASH_REMATCH[2]}"
    pending=""
  else
    printf '%s\n' "$line"
  fi
done < "$file" > "$tmp"

[ -z "$pending" ] || { echo "no sha256 line followed the last url in $file" >&2; exit 1; }
cat "$tmp" > "$file"
rm -f "$tmp"
