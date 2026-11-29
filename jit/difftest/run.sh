#!/usr/bin/env bash
# Differential harness driver — JIT track (see ../PINNED.md, ../../docs/JIT.md).
#
# Builds the pinned upstreams, compiles upstream's Counter with lean-svm,
# then runs the same ELF + scenario through:
#   (a) upstream's Lean conformance oracle  (compile digest)
#   (b) the Lean semantics via SbpfSem      (lean/Main.lean)
#   (c) the Rust JIT engine, executing natively (rust/src/main.rs)
# and compares the observables. Writes RESULTS.md next to this script.
# Exit code 0 iff every comparison agrees.
set -euo pipefail
export PATH="$HOME/.elan/bin:$HOME/.cargo/bin:$PATH"
cd "$(dirname "$0")"
ROOT="$(cd ../.. && pwd)"
DEPS="$ROOT/jit/.deps"

# --- pinned deps -------------------------------------------------------------
if [ ! -d "$DEPS/lean-svm-jit/.git" ] || [ ! -d "$DEPS/lean-svm/.git" ]; then
  "$ROOT/jit/fetch.sh"
fi
SVM_SHA="$(git -C "$DEPS/lean-svm" rev-parse HEAD)"
JIT_SHA="$(git -C "$DEPS/lean-svm-jit" rev-parse HEAD)"

# --- build upstreams + the test program --------------------------------------
( cd "$DEPS/lean-svm" && lake build >/dev/null )
mkdir -p "$DEPS/lean-svm/build"
( cd "$DEPS/lean-svm" && lake exe lean-svm build Examples.Counter \
    Examples.Counter.entrypoint -o build/counter.so >/dev/null )
COUNTER="$DEPS/lean-svm/build/counter.so"
( cd "$DEPS/lean-svm-jit" && lake build >/dev/null )

# --- build the harness --------------------------------------------------------
( cd lean && lake build >/dev/null )
( cd rust && cargo build --release >/dev/null 2>&1 )

# --- run all three ------------------------------------------------------------
CONF_OUT="$(cd "$ROOT" && "$DEPS/lean-svm-jit/.lake/build/bin/lean-svm-jit-conformance" --elf jit/.deps/lean-svm/build/counter.so)"
LEAN_OUT="$(lean/.lake/build/bin/jit-difftest "$COUNTER")"
RUST_OUT="$(rust/target/release/jit-difftest-rust "$COUNTER")"

get() { echo "$1" | grep -o "$2=[^ ]*" | head -1 | cut -d= -f2; }

CONF_FNV="$(get "$CONF_OUT" eager_fnv)"
LEAN_FNV="$(get "$LEAN_OUT" eager_fnv)"
RUST_FNV="$(get "$RUST_OUT" eager_fnv)"
SEM_EXIT="$(get "$LEAN_OUT" sem_exit)"
SEM_R0="$(get "$LEAN_OUT" sem_r0)"
SEM_COUNTER="$(get "$LEAN_OUT" sem_counter)"
JIT_RESULT="$(get "$RUST_OUT" jit_result)"
JIT_COUNTER="$(get "$RUST_OUT" jit_counter)"

FAIL=0
[ "$CONF_FNV" = "$LEAN_FNV" ] && [ "$LEAN_FNV" = "$RUST_FNV" ] || FAIL=1
[ "$SEM_EXIT" = "0" ] || FAIL=1
[ "$SEM_R0" = "0" ] || FAIL=1
[ "$JIT_RESULT" = "ok" ] || FAIL=1
[ "$SEM_COUNTER" = "42" ] && [ "$JIT_COUNTER" = "42" ] || FAIL=1

if [ "$FAIL" = "0" ]; then VERDICT="AGREE"; else VERDICT="DIVERGE"; fi

cat > RESULTS.md <<EOF
# Differential harness — recorded run

Scenario: upstream \`Examples.Counter\` (compiled by pinned lean-svm) executed
on a counter account holding **41** with instruction **Increment (op 1)**.
Expected observable: exit 0, \`r0 = 0\`, counter post-state **42**.

- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)
- Host: $(uname -srm)
- Pins: lean-svm @ $SVM_SHA · lean-svm-jit @ $JIT_SHA
- Counter ELF: $(stat -c %s "$COUNTER") bytes

Semantics reference: upstream's \`SbpfSem\` (the JIT's own source semantics) —
a semantics-vs-JIT differential, not yet an independent-implementation one;
see README.md.

## Upstream conformance oracle (Lean JIT compile digest)

\`\`\`
$CONF_OUT
\`\`\`

## Lean semantics (SbpfSem.runFuel) + Lean JIT digest

\`\`\`
$LEAN_OUT
\`\`\`

## Rust JIT engine (native execution, Eager mode) + Rust JIT digest

\`\`\`
$RUST_OUT
\`\`\`

## Verdict

**$VERDICT** — compile digests $([ "$FAIL" = "0" ] && echo "identical across Lean conformance, Lean harness, and Rust JIT" || echo "MISMATCH — see outputs above");
semantics exit=$SEM_EXIT r0=$SEM_R0 counter=$SEM_COUNTER;
native JIT result=$JIT_RESULT counter=$JIT_COUNTER.
EOF

echo "difftest verdict: $VERDICT"
[ "$FAIL" = "0" ]
