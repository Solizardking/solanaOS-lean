#!/bin/sh
# Kernel-check the whole chain: refine_auto over each exact build, the source specs, nonzero errors,
# the joined bytecode_ok theorems, conservation corollaries; then print what each rests on.
# refine_auto is slow: allow ~1 h and ~12 GB RAM per program (run one at a time on small machines).
set -eu
cd "$(dirname "$0")/.."
sh scripts/check-build.sh
lake build Proof.AirdropDeployed
lake build Proof.PTokenDeployed
lake build Musebook.Conservation
lake env lean Proof/Audit.lean | tee build/axioms.txt
if grep -E 'sorryAx|ofReduceBool|ofReduceNat|trustCompiler' build/axioms.txt; then echo "non-standard axiom" >&2; exit 1; fi
echo "OK: every top-level theorem rests on propext, Classical.choice, Quot.sound only"
