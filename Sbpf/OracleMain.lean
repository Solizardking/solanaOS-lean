/-
  `sbpf-oracle` — Lean side of the differential oracle (issue #3).

    sbpf-oracle gen [N] [SEED]   print N random cases per family + all edge cases
    sbpf-oracle eval HEX         run one bytecode string in the Lean semantics
    sbpf-oracle selftest         encode/decode round-trip on generated programs
-/
import Sbpf.Oracle

open Sbpf Sbpf.Oracle

def families : List (String × List AluOp) :=
  allOps.map (fun op => (op.name, [op])) ++ [("mixed", allOps)]

def gen (n seed : Nat) : IO Unit := do
  let out ← IO.getStdout
  let mut g : Rng := ⟨seed.toUInt64 ||| 1⟩
  for (fam, ops) in families do
    for _ in List.range n do
      let (p, g') := randProgram ops g
      g := g'
      out.putStrLn (caseLine fam p)
  for op in allOps do
    for p in edgePrograms op do
      out.putStrLn (caseLine s!"edge-{op.name}" p)

def evalHex (h : String) : IO UInt32 := do
  match ofHex h.toList >>= decode with
  | some p => IO.println (run p).render; pure 0
  | none => IO.eprintln "sbpf-oracle: cannot decode bytecode"; pure 2

def selftest : IO UInt32 := do
  let mut g : Rng := ⟨0x9E3779B97F4A7C15⟩
  let mut bad := 0
  for _ in List.range 2000 do
    let (p, g') := randProgram allOps g
    g := g'
    if decode (encode p) != some p then bad := bad + 1
  for op in allOps do
    for p in edgePrograms op do
      if decode (encode p) != some p then bad := bad + 1
  IO.println s!"selftest: encode/decode round-trip failures = {bad}"
  pure (if bad = 0 then 0 else 1)

def main (args : List String) : IO UInt32 := do
  match args with
  | ["gen"] => gen 200 1; pure 0
  | ["gen", n] => gen n.toNat! 1; pure 0
  | ["gen", n, s] => gen n.toNat! s.toNat!; pure 0
  | ["eval", h] => evalHex h
  | ["selftest"] => selftest
  | _ =>
    IO.eprintln "usage: sbpf-oracle gen [N] [SEED] | eval HEX | selftest"
    pure 2
