# Differential harness — recorded run

Scenario: upstream `Examples.Counter` (compiled by pinned lean-svm) executed
on a counter account holding **41** with instruction **Increment (op 1)**.
Expected observable: exit 0, `r0 = 0`, counter post-state **42**.

- Date (UTC): 2026-12-06T19:38:34Z
- Host: Linux 7.0.0-44-generic x86_64
- Pins: lean-svm @ f0de151ed2fea5da2008f1e67fd3383d6a499d3d · lean-svm-jit @ e87de67ea11e88ba068924e11eb03000abfa1251
- Counter ELF: 1256 bytes

Semantics reference: upstream's `SbpfSem` (the JIT's own source semantics) —
a semantics-vs-JIT differential, not yet an independent-implementation one;
see README.md.

## Upstream conformance oracle (Lean JIT compile digest)

```
file=jit/.deps/lean-svm/build/counter.so
version=LeanSvmJit.Sbpf.Version.v3 slots=115 blocks=45 entryPc=0
eager_bytes=11147 eager_fnv=5a4fa06bfe8c1070
otf_entry_bytes=764 otf_entry_fnv=07d2d7018d2920ca
```

## Lean semantics (SbpfSem.runFuel) + Lean JIT digest

```
eager_bytes=11147 eager_fnv=5a4fa06bfe8c1070
sem_exit=0 sem_r0=0 sem_counter=42
```

## Rust JIT engine (native execution, Eager mode) + Rust JIT digest

```
eager_bytes=11147 eager_fnv=5a4fa06bfe8c1070
jit_result=ok jit_counter=42
```

## Verdict

**AGREE** — compile digests identical across Lean conformance, Lean harness, and Rust JIT;
semantics exit=0 r0=0 counter=42;
native JIT result=ok counter=42.
