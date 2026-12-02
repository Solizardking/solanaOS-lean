# Differential oracle — Lean semantics vs solana-sbpf (issue #3)

The Phase 1 artifact from [ROADMAP.md](../ROADMAP.md): generate sBPF instruction streams, run each one in the Lean semantics **and** in the reference VM, compare the final machine state exactly, and on any divergence minimize the stream to the smallest reproducing case.

```bash
oracle/run.sh            # 500 random streams per family + all edge cases, seed 1
oracle/run.sh 5000 42    # more cases, another seed
```

`run.sh` writes [RESULTS.md](RESULTS.md) (the per-family equivalence table — the repo's core health metric) and exits non-zero on any divergence, leaving minimized reproducers in `oracle/regressions/`. CI runs it on every PR with the run number as the seed.

## Pieces

| Side | What | Where |
| --- | --- | --- |
| Lean | Straight-line programs (`lddw`, `mov64`, ALU64, `exit`), byte-exact encoder/decoder, the `run` semantics | [`Sbpf/Program.lean`](../Sbpf/Program.lean) over [`Sbpf/Alu64.lean`](../Sbpf/Alu64.lean) |
| Lean | Generators: xorshift64* random streams (1 in 3 operands drawn from word-size corner values) and structured edge cases (every corner × corner pair, both forms, per op) | [`Sbpf/Oracle.lean`](../Sbpf/Oracle.lean) |
| Lean | `sbpf-oracle gen N SEED` / `eval HEX` / `selftest` | [`Sbpf/OracleMain.lean`](../Sbpf/OracleMain.lean) |
| Rust | Loads each bytecode with `Executable::from_text_bytes` (SBPF v0), runs `RequisiteVerifier`, steps the interpreter, compares r0–r9 or the fault kind; greedy slot-deletion minimizer that re-asks the Lean side for every candidate | [`sbpf-diff/src/main.rs`](sbpf-diff/src/main.rs) |

Case format (one per line, Lean → Rust): `family <TAB> bytecode-hex <TAB> expected`, where `expected` is `ok:<r0>,…,<r9>` (16 hex digits each) or `fault:divzero`.

## Honest scope

- **The reference is `solana-sbpf` 0.13.1, not the full LiteSVM stack.** LiteSVM (and Agave) execute programs through Agave's program runtime, which runs this same `solana-sbpf` interpreter/JIT. Driving `solana-sbpf` directly lets us observe all of r0–r9 after `exit` on raw instruction streams, which a deployed-program LiteSVM run cannot (it returns only r0 and account data). Pointing the same case files at a LiteSVM-deployed ELF is a follow-up, not a claim made here.
- **Families covered:** ALU64 ADD/SUB/MUL/DIV/MOD, register and immediate forms, plus `lddw`/`mov64` seeding — exactly the instructions `Sbpf` defines. The harness grows with the model.
- **Version:** SBPF v0. Interpreter only (the JIT feature is off).
- **Observables:** r0–r9 on success; on failure, the fault kind only (DivideByZero at runtime, or the verifier's DivisionByZero for an immediate zero divisor — both are `fault:divzero`). The faulting pc is not compared yet.
- The equivalence rate is an empirical, sampled claim about these families — not a proof that the model refines `solana-sbpf`.

## What it has caught so far

The first run disagreed on 243 of 2,400 cases. The minimizer reduced the first one to two instructions — `add64 r0, r10; exit` — which showed the Lean model's entry state was wrong, not the ALU: solana-sbpf enters with `r1 = MM_INPUT_START` and `r10 = MM_STACK_START + 4096`, the model had all zeros. Fixed in `Sbpf.Regs.entry`, kept as a kernel-checked regression `example` in `Sbpf/Program.lean`; every run since is 100% equal. See [regressions/README.md](regressions/README.md).

A planted wrong expectation is caught (exit 1, one minimized reproducer written), so a green table means the two sides really agreed.
