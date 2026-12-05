#!/usr/bin/env bash
# Test suite for the root package: build every demo executable and run it
# (each exits non-zero on a failed check), plus the oracle's encode/decode
# self-test. Kernel-checked `example`s/theorems are covered by `lake build`.
set -euo pipefail
cd "$(dirname "$0")/.."
exes=(poc-perps poc-x402 poc-airdrop poc-amm poc-swap poc-darkpool poc-attestations poc-rwa poc-ptoken poc-amm-cpi sbpf-oracle)
lake build "${exes[@]}"
fail=0
for e in "${exes[@]:0:${#exes[@]}-1}"; do
  if ./.lake/build/bin/"$e" > /dev/null 2>&1; then echo "PASS $e"; else echo "FAIL $e"; fail=1; fi
done
if ./.lake/build/bin/sbpf-oracle selftest; then echo "PASS sbpf-oracle selftest"; else echo "FAIL sbpf-oracle selftest"; fail=1; fi
exit $fail
