#!/bin/sh
# Rebuild both ELFs, check them against BUILD-HASHES, and check that the instruction words the theorems are about
# (Proof/Built/<name>.lean, generated from the ELF by the kit's spec-gen) are exactly this build's.
set -eu
cd "$(dirname "$0")/.."
sh scripts/build.sh
grep -v '^#' BUILD-HASHES | (sha256sum -c - 2>/dev/null || shasum -a 256 -c -)
pk=.lake/packages/lean-solana-kit
for n in musebook_airdrop musebook_ptoken; do
  node "$pk/scripts/spec-gen.mjs" "build/$n.so" "$n" | cmp -s - "Proof/Built/$n.lean" \
    || { echo "Proof/Built/$n.lean does not match build/$n.so" >&2; exit 1; }
  echo "Proof/Built/$n.lean: the instruction words of build/$n.so"
done
