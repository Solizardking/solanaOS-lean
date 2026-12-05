#!/bin/sh
# Run both programs in LiteSVM (Agave's runtime): every instruction, and the refusals.
set -eu
cd "$(dirname "$0")/.."
cargo run --release -q --manifest-path tests/Cargo.toml -- airdrop build/musebook_airdrop.so
cargo run --release -q --manifest-path tests/Cargo.toml -- ptoken build/musebook_ptoken.so
