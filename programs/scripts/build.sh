#!/bin/sh
# Check every source proof (lake build) and compile each program to build/<name>.so with lean-svm.
set -eu
cd "$(dirname "$0")/.."
lake build Airdrop PToken Musebook
mkdir -p build
lake exe lean-svm build Airdrop Airdrop.entrypoint -o build/musebook_airdrop.so > /dev/null
lake exe lean-svm build PToken PToken.entrypoint -o build/musebook_ptoken.so > /dev/null
for f in build/musebook_airdrop.so build/musebook_ptoken.so; do
  echo "$f: $(wc -c < "$f" | tr -d ' ') bytes, sha256 $( (sha256sum "$f" 2>/dev/null || shasum -a 256 "$f") | cut -c1-64)"
done
