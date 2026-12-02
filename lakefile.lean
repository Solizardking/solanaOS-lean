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
