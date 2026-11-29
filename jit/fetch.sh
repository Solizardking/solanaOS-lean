#!/usr/bin/env bash
# Fetch the pinned JIT-track upstreams into jit/.deps/ (see PINNED.md).
# Idempotent: existing checkouts are re-verified against the pins.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .deps

fetch() {
  local name="$1" url="$2" sha="$3"
  if [ ! -d ".deps/$name/.git" ]; then
    git clone "$url" ".deps/$name"
  fi
  git -C ".deps/$name" fetch --quiet origin "$sha" 2>/dev/null \
    || git -C ".deps/$name" fetch --quiet origin
  git -C ".deps/$name" checkout --quiet --detach "$sha"
  local got
  got="$(git -C ".deps/$name" rev-parse HEAD)"
  if [ "$got" != "$sha" ]; then
    echo "PIN MISMATCH for $name: expected $sha, got $got" >&2
    exit 1
  fi
  echo "$name @ $sha"
}

fetch lean-svm     https://github.com/aeyakovenko/lean-svm.git     0b534f9df7dbb53c39579a1c89f827b26ae20e42
fetch lean-svm-jit https://github.com/aeyakovenko/lean-svm-jit.git e87de67ea11e88ba068924e11eb03000abfa1251
