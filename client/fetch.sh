#!/usr/bin/env bash
# Fetch lean-solana-client at the pinned commit into client/.deps/ (see PINNED.md).
# Idempotent: an existing checkout is re-verified against the pin.
#
# The upstream repo is currently PRIVATE, so this needs GitHub credentials
# that can read Solizardking/lean-solana-client (e.g. `gh auth login`, or a
# token configured as a git URL rewrite). With CLIENT_FETCH_OPTIONAL=1 a
# failed clone prints a notice and exits 0 instead of failing (used by CI,
# where forks and unconfigured runs have no access).
set -euo pipefail
cd "$(dirname "$0")"
URL="https://github.com/Solizardking/lean-solana-client.git"
SHA="415781b6d9ecd6003899b6d1b5a636713e830a7c"
DIR=".deps/lean-solana-client"
mkdir -p .deps
if [ ! -d "$DIR/.git" ]; then
  if ! git clone --quiet "$URL" "$DIR" 2>/dev/null; then
    rm -rf "$DIR"
    msg="cannot clone $URL (private repo: needs read access) — client build skipped"
    if [ "${CLIENT_FETCH_OPTIONAL:-0}" = "1" ]; then
      echo "::notice::$msg"; exit 0
    fi
    echo "$msg" >&2; exit 1
  fi
fi
git -C "$DIR" fetch --quiet origin "$SHA" 2>/dev/null || git -C "$DIR" fetch --quiet origin
git -C "$DIR" checkout --quiet --detach "$SHA"
got="$(git -C "$DIR" rev-parse HEAD)"
if [ "$got" != "$SHA" ]; then
  echo "PIN MISMATCH for lean-solana-client: expected $SHA, got $got" >&2
  exit 1
fi
echo "lean-solana-client @ $SHA"
