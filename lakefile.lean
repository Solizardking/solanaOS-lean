import Lake
open Lake DSL

package «solana-os-lean»

/-! PoC apps: ten proof-of-concept Solana applications in pure Lean 4,
    kernel-checked, zero `sorry`. See poc/README.md — each app is one
    module in `Poc/` with its own demo executable, a static front end
    in `poc/web/`, and a build + verification report in `docs/`. -/

@[default_target]
lean_lib Poc where
  globs := #[.submodules `Poc]

/-! sBPF semantics core (Roadmap Phase 0): the ALU64 family (#1), the
    memory-region model (#2), straight-line programs + the Lean side of
    the differential oracle (#3). Kernel-checked, zero `sorry`. -/
@[default_target]
lean_lib Sbpf where
  globs := #[.submodules `Sbpf]

/-- Differential oracle driver (#3): generates sBPF instruction streams,
    runs them in the Lean semantics, prints cases for `oracle/run.sh`. -/
@[default_target]
lean_exe «sbpf-oracle» where
  root := `Sbpf.OracleMain

/-- End-to-end dark-pool corollaries, composed from `Poc.DarkPool`.
    These used to be checked only with `lake env lean`; they are now a
    default `lake build` target so the three theorems are kernel-checked
    with the rest of the verified core. -/
@[default_target]
lean_lib «proofs» where
  globs := #[.submodules `proofs]

lean_exe «poc-perps» where
  root := `Poc.Perps
  supportInterpreter := true

lean_exe «poc-x402» where
  root := `Poc.X402
  supportInterpreter := true

lean_exe «poc-airdrop» where
  root := `Poc.AirdropExe
  supportInterpreter := true

lean_exe «poc-amm» where
  root := `Poc.AmmExe
  supportInterpreter := true

lean_exe «poc-swap» where
  root := `Poc.Swap
  supportInterpreter := true

lean_exe «poc-darkpool» where
  root := `Poc.DarkPoolExe
  supportInterpreter := true

lean_exe «poc-attestations» where
  root := `Poc.AttestationsExe
  supportInterpreter := true

lean_exe «poc-rwa» where
  root := `Poc.RwaExe
  supportInterpreter := true

lean_exe «poc-ptoken» where
  root := `Poc.PTokenExe
  supportInterpreter := true

lean_exe «poc-amm-cpi» where
  root := `Poc.AmmCpiExe
  supportInterpreter := true
