#!/usr/bin/env bash
# Fetch the pinned lattices-track upstream into lattices/.deps/ (see PINNED.md).
# Sparse checkout: only the lattices/ subproject is materialized.
# Idempotent: an existing checkout is re-verified against the pin.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .deps

name="formal-math"
url="https://github.com/anthropics/formal-math.git"
sha="487d55985d80f85f6b749248c513ec43eae38336"

if [ ! -d ".deps/$name/.git" ]; then
  git clone --filter=blob:none --no-checkout "$url" ".deps/$name"
fi
git -C ".deps/$name" sparse-checkout init --cone 2>/dev/null || true
git -C ".deps/$name" sparse-checkout set lattices
git -C ".deps/$name" fetch --quiet origin "$sha" 2>/dev/null \
  || git -C ".deps/$name" fetch --quiet origin
git -C ".deps/$name" checkout --quiet --detach "$sha"
got="$(git -C ".deps/$name" rev-parse HEAD)"
if [ "$got" != "$sha" ]; then
  echo "PIN MISMATCH for $name: expected $sha, got $got" >&2
  exit 1
fi
echo "$name @ $sha (lattices/ checked out)"
