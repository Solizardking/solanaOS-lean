#!/bin/sh
# DEVNET ONLY. Deploys both programs from a devnet wallet. Keys live outside the repo (default $HOME/.keys):
#   musebook-devnet-deployer.json  (fee payer + upgrade authority; fund it from the devnet faucet)
#   musebook-airdrop-program.json, musebook-ptoken-program.json  (program addresses)
# Refuses any cluster other than devnet; mainnet deploys are in LAUNCH.md and are signed by the owner.
set -eu
cd "$(dirname "$0")/.."
K=${KEYS:-$HOME/.keys}
U=https://api.devnet.solana.com
sh scripts/check-build.sh
for p in airdrop ptoken; do
  solana program deploy "build/musebook_$p.so" --program-id "$K/musebook-$p-program.json" \
    --keypair "$K/musebook-devnet-deployer.json" --upgrade-authority "$K/musebook-devnet-deployer.json" -u "$U"
done
