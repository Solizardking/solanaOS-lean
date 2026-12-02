import Poc.AmmCpi

/-! Thin exe root for `poc-amm-cpi`: the CPI demo driver lives in
    `Poc.AmmCpi.demoMain` so that importing `Poc.AmmCpi` never collides
    with another module's root `main` (see `Poc.AmmExe`). -/

def main : IO Unit := Poc.AmmCpi.demoMain
