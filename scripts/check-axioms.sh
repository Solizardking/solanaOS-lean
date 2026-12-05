#!/usr/bin/env bash
# Kernel-level audit: every theorem in Poc.*, Sbpf.*, and proofs.* depends only on
# propext / Classical.choice / Quot.sound. Needs a prior `lake build`.
# Modules that define `main` (demo executables) cannot be imported together,
# so each of those is audited in its own run; the rest go in one run.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
audit() {  # $1 = output file, rest = module names
  local out="$1"; shift
  { for m in "$@"; do echo "import $m"; done
    sed -n '/^import Lean$/,$p' scripts/AxiomAudit.lean
    echo '#audit_axioms'; } > "$out"
  lake env lean "$out"
}
libs=(); status=0
for f in $(find Poc Sbpf proofs -name '*.lean' | sort); do
  m="${f%.lean}"; m="${m//\//.}"
  if grep -qE '^def main' "$f"; then
    echo "== $m"; audit "$tmp/A_${m//./_}.lean" "$m" || status=1
  else
    libs+=("$m")
  fi
done
echo "== library modules (${#libs[@]})"
audit "$tmp/A_libs.lean" "${libs[@]}" || status=1
exit $status
