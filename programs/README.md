# Musebook programs (Lean → sBPF, proven at the bytecode level)

The live programs behind `poc/web/airdrop.html` and `poc/web/ptoken.html`.

* `Airdrop.lean`, `PToken.lean` — the programs (lean-svm `SolanaM`, Kit blocks).
* `Musebook/*Spec.lean` — what every successful run does (exact final state), `Musebook/*NZ.lean` — no run fails
  with code 0, `Musebook/Conservation.lean` — balances/supply move by exactly the amount.
* `Proof/musebook_*.lean` — `refine_auto`: the compiled ELF refines the Lean source; `Proof/Built/` — the ELF's
  instruction words; `Proof/*Deployed.lean` — the single top-level `bytecode_ok` per program; `Proof/Audit.lean`.
* `tests/` — LiteSVM (Agave runtime) tests; `scripts/` — build, check-build, test, prove, deploy-devnet.

Status, assumptions (compared with lean-amm), devnet IDs and the mainnet steps: **[LAUNCH.md](LAUNCH.md)**.

Built on [Lean Solana Kit](https://github.com/MidTermDev/lean-solana-kit) v0.1.0 and
[lean-svm](https://github.com/aeyakovenko/lean-svm) (Apache-2.0); `Musebook/NZ.lean` adapts lean-amm's
nonzero-exit walk (Apache-2.0, MidTermDev). The `lean-solana-kit` require in `lakefile.toml` is the one line to
switch to Solizardking/lean-solana-client's port once its CPI-aware prover lands.
