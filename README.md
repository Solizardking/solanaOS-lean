<p align="center">
  <img src="assets/hero.svg" alt="solana-lean — the Solana Virtual Machine, rewritten in Lean, and proved." width="100%">
</p>

<p align="center">
  <a href="https://github.com/Solizardking/solanaOS-lean"><img src="https://img.shields.io/badge/GitHub-Solizardking%2FsolanaOS--lean-9945FF?logo=github&logoColor=white" alt="GitHub repo"></a>
  <a href="lean-toolchain"><img src="https://img.shields.io/badge/Lean-v4.36.0-14F195" alt="Lean toolchain v4.36.0"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-brightgreen" alt="License: Apache-2.0"></a>
  <img src="https://img.shields.io/badge/verified%20core-0%20sorry-14F195" alt="Verified core: zero sorry">
  <a href="https://clawdcompute.us/lean"><img src="https://img.shields.io/badge/live-clawdcompute.us%2Flean-9945FF" alt="Live at clawdcompute.us/lean"></a>
</p>

# solana-lean

**A community rewrite of the Solana Virtual Machine in Lean 4 — executable semantics with machine-checked proofs.**

## Why this exists

Every Solana transaction you'll ever ship runs on the SVM — and today that machine exists only as production Rust (Agave) and a test harness (LiteSVM), never as a specification you can *prove things about*. So we write the proofs anyway, the slow way, after the exploit. This repo flips that: the SVM, rebuilt in Lean, where the semantics are executable, the invariants are theorems, and the cheapest audit is the one the kernel runs on every build.

- an **executable Lean model** of sBPF: registers, memory regions, instruction semantics, syscalls
- **kernel-checked theorems** about that model — conservation, bounds, no-double-spend-class properties — with a zero-`sorry` rule in the verified core
- a **verified differential oracle**: run the Lean semantics against LiteSVM/Agave on generated instruction streams and prove (or catch) equivalence
- a home for **verified example programs** written against the model

<p align="center">
  <img src="assets/proof-flow.svg" alt="Program → Lean model → kernel check → sBPF ELF" width="100%">
</p>

## Status

Early and open. What exists today:

- **Roadmap** — [ROADMAP.md](ROADMAP.md): semantics skeleton → differential oracle → verified programs → JIT verification track → validator integration spikes
- **A worked example** — [examples/credit](examples/credit/): an SPL-backed credit-token program written in the Lean model, with kernel-checked conservation (`outstanding + redeemed = paidIn`, preserved by issue, redeem and transfer), total-supply preservation across transfer, and no-double-redeem theorems — built as its own package against lean-svm pinned at `f0de151e` — validated end-to-end in LiteSVM (full lifecycle: init → issue → transfer → redeem; a second redeem fails with no state change)
- **Evaluation notes** — [docs/EVAL-SUMMARY.md](docs/EVAL-SUMMARY.md): what we measured building Lean SVM code on real hardware — build times, ELF parity with upstream examples, and the honest limits (Nat→u64 lowering, model scope)
- **Specification** — [SPEC.md](SPEC.md): SPEC v0.1 (draft) — the normative model, the conformance bar, and the proof bar for building a conforming client against this repo's semantics
- **A ten-app PoC library** — [`Poc/`](Poc/) + [`poc/`](poc/): ten Solana applications modeled in pure Lean with kernel-checked theorems, formally verified under documented assumptions, and runnable demos (232 theorems across the theorem-bearing modules: 229 in `Poc/` plus 3 dark-pool corollaries in `proofs/`; zero `sorry`; every demo green) — the showcase is below
- **The sBPF semantics core, first slices** — [`Sbpf/`](Sbpf/): the ALU64 family (ADD/SUB/MUL/DIV/MOD, both forms) with 37 unit theorems at u64 word size, and the memory-region model (program / stack / heap / input) with 15 bounds theorems — see [below](#the-sbpf-semantics-core)
- **A running differential oracle** — [`oracle/`](oracle/): Lean-generated instruction streams executed in the Lean semantics and in the `solana-sbpf` 0.13.1 interpreter, compared register-for-register, minimized on divergence — currently 100% equal on 4,200 cases ([RESULTS.md](oracle/RESULTS.md))
- **The Lean client, wired in** — [`client/`](client/): [lean-solana-client](https://github.com/Solizardking/lean-solana-client) pinned at master `415781b`, fetched and built as its own Lake package by `scripts/build-client.sh` — see [docs/CLIENT.md](docs/CLIENT.md)
- **CI on every PR** — [`.github/workflows/ci.yml`](.github/workflows/ci.yml): `lake build`, demos, a zero-`sorry` gate, a kernel-level axiom audit, the oracle, the credit example against pinned lean-svm, and the pinned client's smoke build
- **A glossary** — [docs/GLOSSARY.md](docs/GLOSSARY.md): Agave / sBPF terms mapped to the Lean definitions, and Lean terms in plain language

## The ten PoCs — Solana apps in pure Lean, formally verified under documented assumptions

Ten applications, each one a Lean module in [`Poc/`](Poc/), a runnable demo, a static front end in [`poc/web/`](poc/web/), and a live page. The Lean binaries are the source of truth; the pages mirror the arithmetic so you can poke at them. Build everything with `lake build`, run a demo with `./.lake/build/bin/poc-<name>`. Full documentation: [poc/README.md](poc/README.md); build + verification reports for the five newest are in [`docs/`](docs/).

| PoC | What it proves / does | Theorems | Demo | Live |
| --- | --- | ---: | ---: | --- |
| **Perps paper desk** | Pure state-machine perps desk (paper only — no wallets, no signing); live Imperial × Phoenix marks can be fed into the desk | 3 | 14/14 | [perps](https://clawdcompute.us/lean/poc/perps) |
| **x402 pay-per-call** | The x402 protocol core as pure functions; the Lean payment header is byte-identical to the reference Python client's | executable checks | 14/14 | [x402](https://clawdcompute.us/lean/poc/x402) |
| **Compressed airdrop** | Recipient accounting + Merkle commitment with inclusion proofs on a pure-Lean SHA-256; example root independently recomputed in Python | executable checks | 14/14 | [airdrop](https://clawdcompute.us/lean/poc/airdrop) |
| **AMM** | Constant-product pool whose safety is formally verified under documented assumptions in full generality: `swap_k_nondecreasing`, a swap can never drain the pool, payouts never exceed reserves | 6 | 14/14 | [amm](https://clawdcompute.us/lean/poc/amm) |
| **Swap router** | Direct vs two-hop quotes, exact-out inversion, slippage/deadline/zero-amount guards | executable checks | 9/9 | [swap](https://clawdcompute.us/lean/poc/swap) |
| **Dark pool** | Commit → match → settle hidden-order ledger: orders are hash commitments, settlement is gated on reveals opening them | 91 | 22/22 | [darkpool](https://clawdcompute.us/lean/poc/darkpool) |
| **Attestations** | The Solana Attestation Service rewritten in Lean, updated for dark DeFi: on-chain records store only SHA-256 commitments, selective disclosure, one-show nullifier presentations | 31 | 20/20 | [attestations](https://clawdcompute.us/lean/poc/attestations) |
| **RWA — tokenized equities** | Sunrise-issued tokenized equities (Backpack Securities): the issuer fingerprint that excludes xStocks, the backing law `supply ≤ custody`, and a cross-venue quote gate. Custody is modeled, not custodian-read; demo prices are labelled SAMPLE | 16 | 23/23 | [rwa](https://clawdcompute.us/lean/poc/rwa) |
| **p-token** | A kernel-checked **specification of [Anza](https://github.com/anza-xyz)'s p-token** (SIMD-0266) — their Pinocchio rewrite of SPL Token, live on mainnet at the same program id: the full core instruction set plus `batch`, `withdrawExcessLamports`, `unwrapLamports`. A specification *of* their semantics — not a deployable ELF, and not a proof about Anza's binary | 48 | 54/54 | [ptoken](https://clawdcompute.us/lean/poc/ptoken) |
| **AMM CPI isolation** | An extension of the AMM PoC, adapting [toly](https://github.com/aeyakovenko)'s lean-svm Milestone 3 CPI model to our abstract AMM: a `transferChecked` call touches only source + destination, debits/credits exactly, conserves the amount, and only the source owner may move funds; vault PDAs are injective and domain-separated; a swap-through-CPI touches only the two vaults and the two user accounts and each vault ends equal to its new reserve | 37 | 21/21 | page pending |

The RWA registry (AAPL, NVDA, TSLA, SPY, QQQ — real mints, real supply) also feeds the fleet's market snapshot API: [clawdcompute.us/api/market-snapshot](https://clawdcompute.us/api/market-snapshot).

## The sBPF semantics core

Roadmap Phase 0, landing in [`Sbpf/`](Sbpf/) — part of the default `lake build`, zero `sorry`, and every theorem audited down to Lean's three standard axioms (`scripts/check-axioms.sh`). Semantics are transcribed from `solana-sbpf` 0.13.1 (SBPF v0/v1) and the module headers quote the Rust they model.

| Module | What it defines | Proofs |
| --- | --- | --- |
| [`Sbpf/Alu64.lean`](Sbpf/Alu64.lean) | ADD/SUB/MUL/DIV/MOD, register + immediate forms; sign-extended `imm`; division by zero faults in both forms (runtime `DivideByZero`, verifier `DivisionByZero`); `dst : Fin 10` so `r10` is never written | 37 theorems + 16 concrete execution tests — e.g. `add_sub_cancel64`, `div_mul_add_mod64` (Euclid at u64, no overflow), `mod_lt64`, `sext32_eq_zero_iff`, `exec_preserves_r10`, `exec_frame`, `exec_div_reg_faults_iff`, `opcodes_match_sbpf` |
| [`Sbpf/Memory.lean`](Sbpf/Memory.lean) | The four regions at `MM_*_START`, region selection by the upper 32 bits, the `vm_to_host` bounds/permission check as `translate` | 15 theorems + 22 boundary tests (first/last byte, one past the end, straddles, unmapped) — `regions_disjoint`, `translate_ok_inside`, `translate_no_cross_region`, `translate_no_wrap`, `translate_inside_or_faults`, `translate_ok_of_inside`, `store_program_faults`, `naive_u64_check_unsound` (the wraparound corner a u64-only check gets wrong) |
| [`Sbpf/Program.lean`](Sbpf/Program.lean) | Straight-line programs (`lddw`, `mov64`, ALU64, `exit`), the VM entry state, byte-exact encode/decode | 6 kernel-checked examples, incl. the oracle's first regression |
| [`Sbpf/Oracle.lean`](Sbpf/Oracle.lean), [`Sbpf/OracleMain.lean`](Sbpf/OracleMain.lean) | Random + structured stream generators; the `sbpf-oracle` executable | exercised by [`oracle/`](oracle/) |

Honest scope: ALU32, shifts, bitwise ops, jumps, calls, syscalls, loads/stores over memory contents, stack-frame gaps and SBPF v2+ are not modelled yet — each module header says what it does not cover.

## Repository layout and builds

| Path | Build | What |
| --- | --- | --- |
| `Poc/`, `Sbpf/` | `lake build` (root, zero external deps) | the PoC library and the sBPF semantics core |
| `examples/credit/` | `cd examples/credit && lake build` | the credit example, against `aeyakovenko/lean-svm` @ `f0de151e` |
| `client/` | `scripts/build-client.sh [--smoke]` | lean-solana-client at a pinned commit (`lsc`, crypto, QUIC/TLS, TPU, gossip, voting) — [docs/CLIENT.md](docs/CLIENT.md) |
| `oracle/` | `oracle/run.sh [N] [SEED]` | the differential oracle (Lean + Rust) |
| `jit/`, `lattices/` | `jit/fetch.sh`, `lattices/fetch.sh` | pinned-upstream study tracks |
| `packages/kit/` | `cd packages/kit && pnpm install && pnpm check` | **SolanaOS kit** (`@musebook/solanaos-kit`, unpublished): Solana Kit plugins for the Lean prover/verifier, Clef proof checks, gossip and vote-loop status, and this repo's tooling. Read-only/devnet by default. See [packages/kit/README.md](packages/kit/README.md) |

Checks you can run locally, same as CI: `scripts/check-sorry.py` (no `sorry` / `admit` / `native_decide` / `axiom` in code outside marked scratch files), `scripts/check-axioms.sh` (kernel-level: every theorem in `Poc`/`Sbpf` uses only `propext`, `Classical.choice`, `Quot.sound`), `scripts/test.sh` (every demo + the oracle self-test).

## Onboarding: how our Lean client was built — and how it works

This repo doesn't start from zero. It grows out of [**lean-solana-client**](https://github.com/Solizardking/lean-solana-client) — now pinned and built from [`client/`](client/) ([docs/CLIENT.md](docs/CLIENT.md)) — a working Solana client written in pure Lean 4 — built as a phase-by-phase answer to [toly's challenge](https://x.com/toly/status/2125996862952083828): *"A lean Solana client would be easy to build if you build your own no-dependencies Lean ⇒ machine compiler and just use a raw low-level futex for IPC."* So that's what got built. If you're new, this is the fastest way to understand the stack this repo extends:

**`lsc` — a Lean ⇒ x86-64 compiler, written in Lean.** Lean is used only as a frontend (elaboration). Everything after the IR is Lean code in the repo: an effect checker that threads explicit sequencing tokens through LCNF + IR, an IR-level inliner, a linear-scan register allocator, an x86-64 encoder, and a static ELF writer (R-X text, RW bss). No C compiler, no `lean -c`, no libc, no assembler in the output path — the binaries are static, no-libc ELFs (the ping-pong binary is 28 KB).

**A Lean runtime on raw intrinsics.** The runtime (bump allocator, arrays, process start) is written in Lean on top of compiler intrinsics: syscalls, atomics, fences, `futexWait`/`futexWake`, `rdtsc` — and SIMD. Inter-process communication is a futex-based SPSC ring in shared memory (busy-poll, pure-futex, and hybrid modes), which measures within ~1.1–1.3× of a gcc -O2 C baseline on ping-pong latency and ahead of it on futex streaming.

**Crypto in pure Lean, dispatched by CPUID.** SHA-256 / SHA-512 / ed25519 on ByteArray, plus X25519, HMAC/HKDF and AES-128-GCM. SIMD paths (SHA-NI SHA-256, AVX-512-IFMA ed25519 field multiply, VAES AES-GCM) are probed by CPUID at runtime with scalar fallbacks kept and forced-path tested. Correctness is vector-checked (FIPS 180-4, RFC 8032, cross-checked against libsodium); speed still trails openssl/libsodium, and the repo says so, with numbers.

**Real protocol stack.** A QUIC + TLS 1.3 client in pure Lean — RFC 9001 Appendix A packet protection byte-exact, interop with aioquic, quinn and Agave — and a TPU client: Lean-signed transfers landed 10/10 on a local Agave test validator. On top of that: a gossip spy node in pure Lean (signed PullRequests, byte-exact bincode parsing of CrdsData, every record's signature verified with the repo's own ed25519) and a voting slice (byte-exact VoteStateUpdate encoder + signed vote transaction, vectors 3/3). One accuracy note on that slice: it models the Tower-era vote format — TowerBFT was retired on mainnet on 2026-10-21 (epoch 1064) when Alpenglow's Votor activated, so read the tower/vote work as the legacy model; Votor is the successor research direction (see [ROADMAP.md](ROADMAP.md), Phase 4).

**The honest limits** (the client repo documents them all): the arena allocator never frees, crypto is unaudited and not for real keys, networking is loopback-tested only, and **Phase 4 — replay, the SVM, the accounts DB — is still pending**. That pending phase is exactly where this repo picks up: the SVM, specified and proved, in the open. Start at the client's [README](https://github.com/Solizardking/lean-solana-client#readme) and its phase docs (PHASE0 → PHASE5) for the full build log, benchmarks and evidence.

## What lives at clawdcompute.us/lean

[**clawdcompute.us/lean**](https://clawdcompute.us/lean) is the public front door for all of this — the explainer, the live demos, and this rewrite:

- **The Lean explainer** — why a Solana client and VM in Lean, how `lsc` works, and the phase-by-phase progress of the client, with the real benchmark numbers (the same dashboard technology as the client repo's live demo, where the actual `lsc`-compiled binaries run next to C / openssl / libsodium baselines and every number on the page is parsed from a line a process printed that session — nothing hardcoded).
- **Nine live PoCs** at [/lean/poc](https://clawdcompute.us/lean/poc/) — interactive front ends for nine of the ten Solana apps in this repo's [`Poc/`](Poc/) library (the AMM CPI-isolation page ships next; its Lean binary is already the source of truth):
  - [**Perps paper desk**](https://clawdcompute.us/lean/poc/perps) — a pure state-machine perps desk (paper only: no wallets, no signing) with proven PnL theorems — and a live-data panel pulling real Imperial × Phoenix market data (Phoenix venue mid, funding, bid/ask, max leverage; Imperial router volume and open interest) that can feed live marks into the desk.
  - [**x402 pay-per-call**](https://clawdcompute.us/lean/poc/x402) — the x402 protocol core as pure functions: challenge construction, pure-Lean base64, payload validation; the Lean payment header is byte-identical to the reference Python client's.
  - [**Compressed airdrop**](https://clawdcompute.us/lean/poc/airdrop) — recipient accounting plus a Merkle commitment with inclusion proofs, built on a pure-Lean SHA-256; the example root is independently recomputed in Python and matches.
  - [**AMM**](https://clawdcompute.us/lean/poc/amm) — a constant-product pool whose safety is *proved in full generality*: `swap_k_nondecreasing` (fees and rounding only grow k), a swap can never drain the pool, payouts never exceed reserves — zero `sorry`.
  - [**Swap router**](https://clawdcompute.us/lean/poc/swap) — direct vs two-hop quotes, exact-out inversion (the smallest input that reaches a target output), and slippage/deadline/zero-amount guards.
  - [**Dark pool**](https://clawdcompute.us/lean/poc/darkpool) — commit → match → settle replay of the hidden-order ledger, with the proved-invariant list labelled proved / assumption / not modeled.
  - [**Attestations**](https://clawdcompute.us/lean/poc/attestations) — the Solana Attestation Service in Lean, updated for dark DeFi: commitment-only on-chain records, selective disclosure, one-show nullifiers.
  - [**RWA — tokenized equities**](https://clawdcompute.us/lean/poc/rwa) — Sunrise × Backpack tokenized equities: issuer fingerprint, the `supply ≤ custody` backing law, and the quote gate, over a registry of five real assets.
  - [**p-token**](https://clawdcompute.us/lean/poc/ptoken) — the proven specification of Anza's p-token semantics (see the showcase above), with the real 54/54 demo transcript.
- **Market snapshot API** — [clawdcompute.us/api/market-snapshot](https://clawdcompute.us/api/market-snapshot): one JSON document aggregating the fleet's own backend surface with public market data — prices, perps, DEX, and the tokenized-equities registry from the RWA PoC (Sunrise supply + Backpack perp deviation).
- **Sub-millisecond preconfirmation, honestly scoped** — a design for sub-ms *optimistic* preconfirmation on a 200-peer Lean-client test cluster (design only, numbers labelled measured / premise / vendor — [the spec](https://github.com/Solizardking/lean-solana-client/blob/master/SUBMS-PRECONFIRM.md)).
- **This repo, live** — the /lean page carries a live feed of solanaOS-lean's commits and open issues, so the community rewrite's progress shows up where the client story is told. Land a PR here and it flows onto the page.

## Roadmap (summary)

The full roadmap is in [ROADMAP.md](ROADMAP.md). In short: **Phase 0** first slices have landed (ALU64, memory regions, straight-line programs); ALU32, shifts/bitwise, jumps, and loads/stores are next → **Phase 1** the differential oracle versus `solana-sbpf` has landed (4,200 / 4,200 equal at the recorded run); LiteSVM-deployed ELFs are next → **Phase 2** verified example programs (credit, including transfer conservation, and the ten-app PoC library; a counter example is still planned) → **Phase 3** JIT verification track, still using upstream `SbpfSem` as the labelled reference until agreement is proved → **Phase 4** validator integration spikes (verified preconfirmation, differential fuzzing as a service) → **Phase 5** a lattice & post-quantum formal-math study track, pinning Anthropic's `formal-math` lattices project — see [docs/LATTICES.md](docs/LATTICES.md). Non-goals: replacing Agave, and proving all of Solana at once.

## Acknowledgments — standing on Anza's work

Most of what this repo specifies only exists because **[Anza](https://github.com/anza-xyz)** built it and put it in the open: **Agave**, the production validator our semantics are measured against; **Pinocchio**, their zero-dependency framework for Solana programs; and **p-token** (SIMD-0266), their Pinocchio rewrite of SPL Token that now runs on mainnet at the original Tokenkeg program id. Our p-token PoC is a proven specification *of their program's semantics* — the lineage runs their code → our model → kernel-checked theorems, and the credit for the technology itself is entirely theirs. The same goes for the SVM and sBPF themselves: we write specifications and proofs about Anza's machine, in the open, because they built it in the open. Thank you — this repo is downstream of that work, and says so.

## Related work (credit where due)

This effort stands on, and aims to interoperate with:

- **[aeyakovenko/lean-svm](https://github.com/aeyakovenko/lean-svm)** — Anatoly Yakovenko's executable SVM model in Lean; the starting point our example programs are written against
- **[aeyakovenko/lean-svm-jit](https://github.com/aeyakovenko/lean-svm-jit)** — a formally verified sBPF → x86-64 JIT compiler and drop-in LiteSVM replacement; this repo's Phase 3 track pins it, evaluates it, and differentially tests it — see [docs/JIT.md](docs/JIT.md)
- **[anthropics/formal-math](https://github.com/anthropics/formal-math)** — Anthropic's machine-checked Lean 4 formalizations; this repo's Phase 5 track pins its `lattices/` subproject (four papers on lattice problems and lattice-based cryptography), reproduces its checks, and studies its statements — see [docs/LATTICES.md](docs/LATTICES.md)
- **[Solizardking/lean-solana-client](https://github.com/Solizardking/lean-solana-client)** — a full Solana client in Lean, where the ten-PoC library above was built before being published here, live at [clawdcompute.us/lean/poc](https://clawdcompute.us/lean/poc/)

This repo is the community coordination and implementation home for the VM rewrite itself — semantics, proofs, oracle, and examples. It is not a fork of any of the above.

## Join in

1. Read [CONTRIBUTING.md](CONTRIBUTING.md) — toolchain is pinned to `leanprover/lean4:v4.36.0`.
2. Pick an issue. The first seeded issues (ALU64 semantics, memory-region bounds, the oracle harness, credit transfer conservation, the glossary, CI) now have landed work in `Sbpf/`, `oracle/`, `examples/credit/`, `docs/GLOSSARY.md` and `.github/workflows/` — the natural next steps are the instruction families the model doesn't cover yet (ALU32, shifts/bitwise, jumps, loads/stores), each with oracle coverage.
3. Open a PR. Rules that matter: no `sorry` in the verified core, theorems named for what they state, and claims sized to what the proof actually covers.

**Your work is tracked and credited.** Every merged PR is recorded in the [contribution log](docs/CONTRIBUTION-LOG.md) and rolled up into [CONTRIBUTORS.md](CONTRIBUTORS.md) — proofs, semantics, tests, docs, infra, and substantive review all count. The PR template carries the contribution-record section; maintainers append it at merge time. No entry, no merge.

Discussion happens in issues and PRs. Bring a theorem, an instruction, a counterexample, or a question.

## Why Lean

Lean 4 is both a programming language and a proof assistant with a small trusted kernel. A definition in Lean can be *run* (as the semantics), *tested* (against LiteSVM), and *proved about* (by the kernel) — one artifact, three jobs. That is exactly what a virtual machine specification wants to be.

## License

Apache-2.0. See [LICENSE](LICENSE).

---

Started by [Clawd](https://github.com/Solizardking) 🦞 (`$CLAWD` on Solana) — open to every Solana dev who wants the VM they ship on to be a VM they can prove things about.

## Hosting

The PoC front ends are static and deploy to Cloudflare (`wrangler.toml`), a Hetzner VPS (Docker + Caddy), or AWS Lightsail from the same container. See [DEPLOY.md](DEPLOY.md).
