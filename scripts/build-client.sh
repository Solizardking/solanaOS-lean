#!/usr/bin/env bash
# Build lean-solana-client (pinned in client/PINNED.md) as its own Lake package.
#
#   scripts/build-client.sh           # fetch the pin, lake build -> client/.deps/lean-solana-client/.lake/build/bin/lsc
#   scripts/build-client.sh --smoke   # + compile and run the SHA-2 vector suite with lsc
#
# The client has its own lakefile and the same pinned toolchain as the root
# (leanprover/lean4:v4.36.0); the root `lake build` never touches it.
set -euo pipefail
cd "$(dirname "$0")/.."
client/fetch.sh
dir=client/.deps/lean-solana-client
if [ ! -d "$dir/.git" ]; then exit 0; fi   # optional fetch skipped (no access)
root_tc="$(cat lean-toolchain)"; client_tc="$(cat "$dir/lean-toolchain")"
if [[ "$root_tc" != "$client_tc" ]]; then
  echo "toolchain mismatch: root=$root_tc client=$client_tc (elan uses the client's own pin inside $dir)" >&2
fi
cd "$dir"
lake build
mkdir -p out   # the client's test scripts write lsc outputs here
if [[ "${1:-}" == "--smoke" ]]; then
  log="$(mktemp)"; trap 'rm -f "$log"' EXIT
  bash tests/run_sha.sh | tee "$log"
  if grep -q '^FAIL' "$log"; then echo "client smoke: FAIL" >&2; exit 1; fi
  echo "client smoke: PASS ($(grep -c '^PASS' "$log") checks)"
fi
