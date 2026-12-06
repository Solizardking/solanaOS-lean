# SPEC — the Solana Virtual Machine, specified in Lean

**Version 0.2 — DRAFT.** 2026-12-04. This document supersedes SPEC v0.1
(2026-11-30) in full. Claims that cited "SPEC v0.1" still refer to that
text; new claims should cite v0.2. This document is a draft: it pins what
the repository already pins, and labels the rest as in progress.
Implementations state conformance against a spec version, never against
"the spec" in the abstract.

Changes from v0.1 are status and assumption wording only — no model rule
in §§3–5 is silently weakened. In particular: the Phase 0 first slices
(`Sbpf/` ALU64, memory regions, straight-line programs) and the
`oracle/` harness versus `solana-sbpf` have merged (PR #7); the credit
example's transfer-conservation theorems have landed; the ten-app PoC
library is in `Poc/`; and proved properties are described as
**formally verified under documented assumptions**. The credit package
is kernel-checked with zero `sorry`, but `#print axioms` on its memory
theorems includes lean-svm `bv_decide` native-SAT-certificate axioms
(see examples/credit/README.md). The root `Poc`, `Sbpf`, and `proofs`
libraries audit to only `propext` / `Classical.choice` / `Quot.sound`.

## 1. Purpose and scope

This spec is the contract for building a conforming Solana client against
this repository's semantics: an **executable sBPF semantics**, an
**account and memory model**, and a **syscall surface** — each only as far
as it is actually covered (§8). The primary language is Lean 4, because one
artifact must do three jobs here: run as the semantics, be tested against
production implementations, and be proved about by the kernel. The
conformance bar itself (§4) is behavioural, so an implementation in another
language conforms by meeting the same bars, not by resembling the Lean code.

### 1.1 Honest scoping

- This repository's own Phase 0 **first slices** have merged: the ALU64
  family, the memory-region model, and straight-line program encoding
  live in `Sbpf/` (ROADMAP.md Phase 0). The rest of Phase 0 — ALU32,
  shifts/bitwise, jumps, and loads/stores over region contents — is not
  yet merged, and is not claimed. The roadmap's rule still applies: if it
  isn't merged, it isn't claimed. For instruction families not yet in
  `Sbpf/`, and for JIT semantics-agreement (Phase 3), the labelled
  reference remains upstream's `SbpfSem`, pinned in §6.2 — used as the
  reference, never passed off as this repo's own.
- The model is a **one-invocation model** (docs/EVAL-SUMMARY.md): a single
  program invocation over its input accounts. Cross-program invocation as a
  modelled behaviour, the accounts database, and consensus are out of scope
  until someone builds them.
- A theorem covers what it covers. Where this spec cites a proved property,
  it cites the scope the proof actually has.

### 1.2 Non-goals

- Replacing Agave. The production validator is Rust and stays Rust; this
  spec gives it a formal counterpart.
- Proving all of Solana at once. The model grows instruction by
  instruction, syscall by syscall, each with its proof.
- Modelling Agave's runtime as a whole. The JIT reference's boundary
  theorems (§3.5) model the IX/CPI rules, not the runtime.

## 2. How to read this document

- **NORMATIVE** — a conforming implementation must satisfy this, and the
  repository pins it today by a theorem, a test, or a recorded run.
- **INFORMATIVE** — descriptive context: design targets, upstream facts, or
  work in progress. Nothing labelled informative is a conformance
  requirement yet.

## 3. The model

### 3.1 Machine state — NORMATIVE as a decomposition, in progress as code

A conforming semantics defines, at minimum (ROADMAP.md, Phase 0):

- 11 registers and a program counter;
- four memory regions: **program, stack, heap, input**;
- a step function over that state, executable in the host language.

The reference semantics (`SbpfSem` in the pinned JIT upstream) realise this
as an executable operational semantics with 4-region guest memory, 64-deep
call frames, and compute-unit metering (docs/JIT-EVAL.md §1). This repo's
own definitions are in progress (§8); when they land, §4's harness is where
they must agree with the reference.

### 3.2 Instruction semantics — IN PROGRESS

- The instruction format is the 64-bit sBPF encoding; opcode classes are
  ALU64, ALU32, jump, load/store, and syscall (ROADMAP.md, Phase 0).
- The reference implementation covers sBPF **v0..v3** (docs/JIT-EVAL.md §1).
  Coverage claims beyond that are not made.
- Semantics land family by family, each with unit proofs; the seeded
  starter issues track ALU64 semantics (issue #1) and memory regions
  (issue #2).
- **Design rule (NORMATIVE):** theorems are stated at the machine's word
  size from the start. Properties proved over unbounded naturals do not
  survive lowering to u64 unchanged (docs/EVAL-SUMMARY.md); a conformance
  claim resting on a Nat-level statement about u64 behaviour is not a
  claim this spec recognises.

### 3.3 Memory model — IN PROGRESS

Each region of §3.1 has stated bounds, and every load/store in the semantics
is checked against them; bounds theorems land with the region definitions
(issue #2). In the reference implementation, guest accesses carry inline
four-region bounds checks in the compiled output (docs/JIT.md).

### 3.4 Account model — PARTIAL

The worked example (examples/credit) exercises the one-invocation account
model: programs read and write account data held in the model state, and
**post-execution account data is a conformance observable** (§4.1). The
credit program's theorems cover its factored accounting steps over that
state — not SPL token internals (examples/credit/README.md). Account
ownership, lamports, and CPI-mediated changes are conformance-relevant only
where a cited proof or differential case actually covers them.

### 3.5 Syscall surface — PLANNED for this repo's semantics

The syscall class exists in the decoding (§3.2); the modelled surface grows
syscall by syscall (§1.2). Within the JIT reference's own proof scope, the
IX/CPI boundary rules are proved upstream (docs/JIT-EVAL.md §1):
read-only-account immutability, owner-only debit, the 10 KiB realloc cap,
lamport conservation, CPI depth ≤ 4, and no privilege escalation. Those
theorems are the reference's, at the reference's scope; this repo's own
syscall semantics are planned (§8).

## 4. Conformance bar

### 4.1 Observables

Conformance is judged on what an observer can see:

- exit code;
- return value (`r0`);
- post-execution account data;

and, where a JIT is one of the implementations under test, equality of the
compiled-code digest across producers (jit/difftest/README.md).

### 4.2 The differential rule

Identical inputs must produce identical observables in the implementation
under test and in the reference. A divergence is a bug in one of them —
never a tolerable difference — and lands in this repo as a minimized
regression case (ROADMAP.md, Phase 1). The general form of this oracle runs
the semantics against LiteSVM/Agave on generated instruction streams; that
is Phase 1, in progress.

### 4.3 Recorded evidence

The harness in `jit/difftest/` has one recorded run (2026-11-29,
`jit/difftest/RESULTS.md`): upstream's Counter program (account holding 41,
`Increment`) executed three ways —

- compile digest identical across upstream's Lean conformance oracle, this
  repo's Lean harness, and the Rust JIT engine: 11,147 bytes emitted,
  FNV-1a `5a4fa06bfe8c1070`;
- Lean semantics (`SbpfSem.runFuel`): exit 0, `r0 = 0`, counter **42**;
- native Rust JIT execution: success, counter **42**.

Verdict: **AGREE**. Stated at its true scope: the semantics in that run are
upstream's own — the JIT's source semantics — so v1 checks
proved-refinement against actual execution and Lean↔Rust compiler
conformance on a real program. It is not yet an independent-implementation
differential; it becomes one when this repo's Phase 0 semantics slot in as
the reference (jit/difftest/README.md).

### 4.4 What "conforming" means under v0.1

An implementation conforms to SPEC v0.1 for a stated program/instruction
subset when:

1. it reproduces the reference observables (§4.1) on the differential suite
   for that subset with zero divergences;
2. every property it asserts as *proved* meets the proof bar (§5) at the
   scope it states;
3. it cites the spec version it targets.

## 5. Proof bar

- **Kernel-checked, zero `sorry`** in the verified core (CONTRIBUTING.md).
  No hand-declared axioms; no `sorryAx` anywhere in a cited proof chain.
- **The `bv_decide` boundary, stated exactly** (docs/JIT-EVAL.md §2, §4):
  the reference implementation's headline theorems — spot-checked:
  `jit_bounty_bridge`, `ix_deserialize_lamport_conservation`,
  `sbpf_terminates_within_cu` — depend only on the three standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`). The
  encoder-roundtrip chain (`x64_decode_encode_roundtrip`, and
  `jit_assembled_no_ud` through it) additionally depends on five
  `bv_decide` native-reflection axioms arising from byte-encoding helper
  lemmas in `X64.lean`. Those axioms extend the trusted base with the
  native-code evaluator for those lemmas; they are small, standard, and
  mechanically removable (prove the helpers by kernel reduction). Any
  citation of an affected theorem must disclose this dependency —
  `native_decide`/`bv_decide` is never a silent substitute for proof.
- **Assumptions are labelled `ASSUMPTION`** at the site where they are
  relied on, with their content stated — never buried in a dependency.
- **Theorems are named for what they state**, and claims are sized to
  proofs (CONTRIBUTING.md). Overclaiming is the one unforgivable sin in a
  verification repo; it is also a conformance failure under this spec.

## 6. Pinned facts

### 6.1 Toolchain

`leanprover/lean4:v4.36.0` (the repo's `lean-toolchain` file; the same pin
as both upstreams). The verified core carries zero third-party Lean
dependencies.

### 6.2 Reference implementations

Pinned, not vendored; the pin record is `jit/PINNED.md`, and pin bumps are
deliberate, recorded events with a conformance + difftest re-run.

| Repo | Pin | Role |
| --- | --- | --- |
| `aeyakovenko/lean-svm` | `f0de151ed2fea5da2008f1e67fd3383d6a499d3d` | Lean → sBPF v3 compiler the examples are written against |
| `aeyakovenko/lean-svm-jit` | `e87de67ea11e88ba068924e11eb03000abfa1251` | Verified sBPF v0..v3 → x86-64 JIT; source of the reference semantics |

Both are the work of Anatoly Yakovenko, credited here as upstream author;
he is not a contributor to this repository, and this spec asserts nothing
on his behalf. Licensing: `lean-svm` ships the Apache-2.0 license text;
`lean-svm-jit` also carries the Apache-2.0 LICENSE upstream (added in
upstream commit `f98c548`, after the pinned commit above).

### 6.3 Worked example and versioning

- `examples/credit/` is the worked verified example: conservation
  (`outstanding + redeemed = paidIn`, preserved by issue, redeem, and
  transfer) and no-double-redeem (a used receipt rejects with error 6001,
  state untouched), kernel-checked with zero `sorry` and formally
  verified under documented assumptions. Those assumptions include the
  lean-svm `readU64`/`writeU64` lemmas, which are proved with `bv_decide`
  and therefore contribute its auxiliary native-SAT-certificate axioms
  (`#print axioms`; see examples/credit/README.md). The program compiles
  to a 7,640-byte sBPF ELF and is validated end-to-end in LiteSVM, at the
  scope stated in §3.4.
- Spec versions supersede explicitly. An implementation or claim cites its
  version (e.g. "targets SPEC v0.1"); when a section's status changes
  (§8), the change ships in a new version, not as a silent edit to this
  one.

## 7. Building your own client against this spec

Read order: README.md → ROADMAP.md → this spec → docs/EVAL-SUMMARY.md
(what was measured, and the honest limits) → examples/credit (the style,
end to end) → docs/JIT.md and docs/JIT-EVAL.md → jit/PINNED.md →
jit/difftest/ (run it).

Conformance checklist:

1. Pin the toolchain (§6.1).
2. Implement the model domains (§3), stating theorems at word size (§3.2).
3. Run the differential harness against the reference; zero divergences
   on your claimed subset (§4).
4. Meet the proof bar for every property you call proved (§5).
5. Cite the spec version you target (§6.3).

Contributing back follows CONTRIBUTING.md: one concern per PR, CI green
(build, tests, sorry-check), and a contribution-record entry — no entry,
no merge.

## 8. Status

| Area | State | Traceable to |
| --- | --- | --- |
| Machine state & instruction decoding | partial — 11 registers, PC, region layout, and 64-bit encoding for the straight-line fragment | `Sbpf/Program.lean`, `Sbpf/Memory.lean`; ROADMAP.md Phase 0 |
| Instruction semantics | in progress — ALU64 ADD/SUB/MUL/DIV/MOD landed (37 theorems); ALU32, shifts/bitwise, jumps, loads/stores not yet | issue #1 (closed); `Sbpf/Alu64.lean`; ROADMAP.md Phase 0 |
| Memory regions & bounds | first slice landed — program / stack / heap / input, 15 bounds theorems; loads/stores over region contents next | issue #2 (closed); `Sbpf/Memory.lean` |
| Account model | partial — one-invocation model, exercised by the worked example; CPI / accounts DB out of scope | docs/EVAL-SUMMARY.md; examples/credit/README.md |
| Syscall surface | planned | ROADMAP.md; boundary theorems exist in the JIT reference only (§3.5) |
| Differential oracle | in progress — `oracle/` vs `solana-sbpf` 0.13.1, 4,200 / 4,200 equal at the recorded run; JIT Counter AGREE; LiteSVM-deployed ELFs next | oracle/RESULTS.md; jit/difftest/RESULTS.md; issue #3; ROADMAP.md Phase 1 |
| JIT track | pinned reference, evaluated | jit/PINNED.md; docs/JIT-EVAL.md |
| Verified examples | credit merged, including transfer conservation; ten-app PoC library in `Poc/` (formally verified under documented assumptions); a counter example is still planned | examples/credit/; `Poc/`; ROADMAP.md Phase 2 |
