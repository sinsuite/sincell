#!/usr/bin/env bash
# Stage the SinCell Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.sincell-nightly"
mv "$stage/bin/sincell" "$stage/bin/.sincell-nightly/sincell"
cp "$here/nightly-arch-launch.sh" "$stage/bin/sincell"
chmod 755 "$stage/bin/sincell"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
