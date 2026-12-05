/-
  Sbpf.Oracle — instruction-stream generators for the differential oracle
  (issue #3): random and structured (edge-value) ALU64 streams, plus the
  line format shared with the Rust side in `oracle/`.

  Each case is a straight-line program: `lddw` seeds r0–r9, then a run of
  ALU64 instructions, then `exit`. The Lean semantics (`Sbpf.run`) produce
  the expected outcome; the harness runs the same bytes in solana-sbpf.
-/
import Sbpf.Program

namespace Sbpf.Oracle

/-- xorshift64* — deterministic, seedable, dependency-free. -/
structure Rng where
  s : UInt64

def Rng.next (g : Rng) : UInt64 × Rng :=
  let x := g.s
  let x := x ^^^ (x >>> 12)
  let x := x ^^^ (x <<< 25)
  let x := x ^^^ (x >>> 27)
  (x * 0x2545F4914F6CDD1D, ⟨x⟩)

def Rng.below (g : Rng) (n : Nat) : Nat × Rng :=
  let (x, g) := g.next
  (x.toNat % n, g)

/-- Word-size corner values: zero, one, sign boundaries, all-ones. -/
def edge64 : List UInt64 :=
  [0, 1, 2, 3, 0x7FFFFFFF, 0x80000000, 0xFFFFFFFF, 0x100000000,
   0x7FFFFFFFFFFFFFFF, 0x8000000000000000, 0xFFFFFFFFFFFFFFFE, 0xFFFFFFFFFFFFFFFF]

def edge32 : List UInt32 := [0, 1, 2, 7, 0x7FFFFFFF, 0x80000000, 0xFFFFFFFE, 0xFFFFFFFF]

/-- A u64 operand: 1 in 3 an edge value, otherwise uniform. -/
def Rng.word (g : Rng) : UInt64 × Rng :=
  let (k, g) := g.below 3
  if k = 0 then
    let (i, g) := g.below edge64.length
    (edge64.getD i 0, g)
  else g.next

def Rng.imm (g : Rng) : UInt32 × Rng :=
  let (k, g) := g.below 3
  if k = 0 then
    let (i, g) := g.below edge32.length
    (edge32.getD i 0, g)
  else
    let (x, g) := g.next
    (x.toUInt32, g)

def allOps : List AluOp := [.add, .sub, .mul, .div, .mod]

def _root_.Sbpf.AluOp.name : AluOp → String
  | .add => "add" | .sub => "sub" | .mul => "mul" | .div => "div" | .mod => "mod"

def seedRegs (g : Rng) : List Insn × Rng := Id.run do
  let mut g := g
  let mut out := []
  for i in List.finRange 10 do
    let (v, g') := g.word
    g := g'
    out := out ++ [Insn.lddw i v]
  return (out, g)

def randInsn (ops : List AluOp) (g : Rng) : Insn × Rng :=
  let (oi, g) := g.below ops.length
  let (d, g) := g.below 10
  let (form, g) := g.below 2
  let (s, g) := g.below 11
  let (imm, g) := g.imm
  let src : Operand := if form = 0 then .imm imm else .reg ⟨s % 11, Nat.mod_lt _ (by decide)⟩
  (.alu ⟨ops.getD oi .add, ⟨d % 10, Nat.mod_lt _ (by decide)⟩, src⟩, g)

/-- A random stream: seed, 1–12 ALU instructions drawn from `ops`, exit. -/
def randProgram (ops : List AluOp) (g : Rng) : List Insn × Rng := Id.run do
  let (seed, g) := seedRegs g
  let (n, g) := g.below 12
  let mut g := g
  let mut body := []
  for _ in List.range (n + 1) do
    let (i, g') := randInsn ops g
    g := g'
    body := body ++ [i]
  return (seed ++ body ++ [.exit], g)

/-- Structured cases: every (edge, edge) pair for one op, both forms. -/
def edgePrograms (op : AluOp) : List (List Insn) :=
  (edge64.flatMap fun a => edge64.map fun b =>
    [Insn.lddw 1 a, .lddw 2 b, .alu ⟨op, 1, .reg 2⟩, .exit]) ++
  (edge64.flatMap fun a => edge32.map fun i =>
    [Insn.lddw 1 a, .alu ⟨op, 1, .imm i⟩, .exit])

def hex2 (b : UInt8) : String :=
  let d := "0123456789abcdef".toList
  String.ofList [d.getD (b.toNat / 16) '0', d.getD (b.toNat % 16) '0']

def toHex (bs : List UInt8) : String := String.join (bs.map hex2)

def hexWord (x : UInt64) : String :=
  toHex ((List.range 8).reverse.map fun i => (x >>> (8 * i).toUInt64).toUInt8)

def _root_.Sbpf.Outcome.render : Outcome → String
  | .ok rs => "ok:" ++ ",".intercalate (rs.map hexWord)
  | .fault .divideByZero => "fault:divzero"

def ofHexDigit (c : Char) : Option Nat :=
  if '0' ≤ c ∧ c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c ∧ c ≤ 'f' then some (c.toNat - 'a'.toNat + 10)
  else if 'A' ≤ c ∧ c ≤ 'F' then some (c.toNat - 'A'.toNat + 10)
  else none

def ofHex : List Char → Option (List UInt8)
  | [] => some []
  | a :: b :: rest => do
    let x ← ofHexDigit a
    let y ← ofHexDigit b
    let r ← ofHex rest
    pure ((16 * x + y).toUInt8 :: r)
  | _ => none

/-- One case line: `family <TAB> bytecode-hex <TAB> expected-outcome`. -/
def caseLine (family : String) (p : List Insn) : String :=
  s!"{family}\t{toHex (encode p)}\t{(run p).render}"

end Sbpf.Oracle
