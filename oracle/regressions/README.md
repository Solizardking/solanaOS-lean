# Oracle regressions

`oracle/run.sh` writes a file here for each divergence it finds (at most 25 per run): the family, the original stream, the minimized stream, and what each side produced. A divergence that reflects a real model bug is fixed in `Sbpf/` and the minimized stream is kept as a kernel-checked `example` next to the fix.

## Log

| # | Found | Minimized stream | Lean (before fix) | solana-sbpf | Root cause | Fixed in |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | first oracle run, 2026-12-02 (243 / 2,400 cases diverged) | `0fa0000000000000 9500000000000000` = `add64 r0, r10; exit` | `r0 = 0` | `r0 = 0x200001000` | model entry state was all zeros; solana-sbpf enters with `r1 = MM_INPUT_START`, `r10 = MM_STACK_START + 4096` | `Sbpf.Regs.entry` + regression `example` in `Sbpf/Program.lean` |
