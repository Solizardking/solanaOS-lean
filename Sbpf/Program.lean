/-
  Sbpf.Program — straight-line sBPF programs over the ALU64 model: `lddw`,
  `mov64`, the ALU64 family and `exit`, with a byte-exact encoder/decoder
  (8-byte slots, `lddw` takes two). This is the Lean side of the
  differential oracle (issue #3): `Sbpf.Oracle` generates programs, runs
  them here, and the Rust harness in `oracle/` runs the same bytes in the
  solana-sbpf interpreter and compares r0–r9.

  Semantics follow solana-sbpf 0.13.1 SBPF v0 (`MOV64_IMM`: `dst = imm as
  u64`, sign-extended; `LD_DW_IMM`: `dst = imm_lo | imm_hi << 32`).
  Zero `sorry`, no axioms.
-/
import Sbpf.Alu64

namespace Sbpf

/-- A straight-line instruction. -/
inductive Insn where
  | lddw (dst : Fin 10) (v : UInt64)
  | mov  (dst : Fin 10) (src : Operand)
  | alu  (i : AluInsn)
  | exit
  deriving DecidableEq, Repr

/-- Result of running a program: the final `r0`–`r9`, or a fault. -/
inductive Outcome where
  | ok (regs : List UInt64)
  | fault (f : Fault)
  deriving DecidableEq, Repr

/-- Entry register file, as solana-sbpf 0.13.1 sets it up for SBPF v0:
    `r1 = MM_INPUT_START` (the serialized input), `r10 = MM_STACK_START +
    stack_frame_size` (frame pointer, 4 KiB frames), everything else zero.
    The first oracle run found exactly this: with an all-zero entry state,
    `add64 r0, r10` diverged from solana-sbpf (minimized to two slots). -/
def Regs.entry : Regs := fun i =>
  if i = 1 then 0x400000000 else if i = 10 then 0x200001000 else 0

/-- One instruction. `none` = exit. -/
def Insn.step (r : Regs) : Insn → Except Fault (Option Regs)
  | .lddw d v => .ok (some (r.set d v))
  | .mov d s  => .ok (some (r.set d (s.value r)))
  | .alu i    => (i.exec r).map some
  | .exit     => .ok none

/-- Run until `exit` (or the end of the list, treated as an implicit exit). -/
def runFrom (r : Regs) : List Insn → Except Fault Regs
  | [] => .ok r
  | i :: is =>
    match i.step r with
    | .error f => .error f
    | .ok none => .ok r
    | .ok (some r') => runFrom r' is

def run (p : List Insn) : Outcome :=
  match runFrom Regs.entry p with
  | .ok r => .ok ((List.finRange 10).map fun i => r i.castSucc)
  | .error f => .fault f

/-! ### Encoding (little-endian 8-byte slots) -/

def le32 (x : UInt32) : List UInt8 :=
  [x.toUInt8, (x >>> 8).toUInt8, (x >>> 16).toUInt8, (x >>> 24).toUInt8]

def slot (opc : UInt8) (dst src : Nat) (imm : UInt32) : List UInt8 :=
  [opc, (dst + 16 * src).toUInt8, 0, 0] ++ le32 imm

def Operand.srcReg : Operand → Nat
  | .reg s => s.val
  | .imm _ => 0

def Operand.immBits : Operand → UInt32
  | .reg _ => 0
  | .imm i => i

def Insn.encode : Insn → List UInt8
  | .lddw d v => slot 0x18 d.val 0 v.toUInt32 ++ slot 0x00 0 0 (v >>> 32).toUInt32
  | .mov d s  => slot (match s with | .imm _ => 0xb7 | .reg _ => 0xbf) d.val s.srcReg s.immBits
  | .alu i    => slot i.opcode i.dst.val i.src.srcReg i.src.immBits
  | .exit     => slot 0x95 0 0 0

def encode (p : List Insn) : List UInt8 := p.flatMap Insn.encode

/-! ### Decoding (for minimization: the harness hands back shrunk bytes) -/

def rd32 (b0 b1 b2 b3 : UInt8) : UInt32 :=
  b0.toUInt32 ||| (b1.toUInt32 <<< 8) ||| (b2.toUInt32 <<< 16) ||| (b3.toUInt32 <<< 24)

def aluOfOpcode (o : UInt8) : Option (AluOp × Bool) :=
  match o.toNat with
  | 0x07 => some (.add, false) | 0x0f => some (.add, true)
  | 0x17 => some (.sub, false) | 0x1f => some (.sub, true)
  | 0x27 => some (.mul, false) | 0x2f => some (.mul, true)
  | 0x37 => some (.div, false) | 0x3f => some (.div, true)
  | 0x97 => some (.mod, false) | 0x9f => some (.mod, true)
  | _ => none

def decode : List UInt8 → Option (List Insn)
  | [] => some []
  | o :: rb :: _ :: _ :: i0 :: i1 :: i2 :: i3 :: rest =>
    let dst := rb.toNat % 16
    let src := rb.toNat / 16
    let imm := rd32 i0 i1 i2 i3
    if h : dst < 10 then
      let d : Fin 10 := ⟨dst, h⟩
      let operand (isReg : Bool) : Option Operand :=
        if isReg then (if hs : src < 11 then some (.reg ⟨src, hs⟩) else none) else some (.imm imm)
      if o = 0x18 then
        match rest with
        | 0 :: _ :: _ :: _ :: j0 :: j1 :: j2 :: j3 :: rest' =>
          let v := imm.toUInt64 ||| ((rd32 j0 j1 j2 j3).toUInt64 <<< 32)
          (decode rest').map (.lddw d v :: ·)
        | _ => none
      else if o = 0xb7 then (do let s ← operand false; (decode rest).map (.mov d s :: ·))
      else if o = 0xbf then (do let s ← operand true; (decode rest).map (.mov d s :: ·))
      else if o = 0x95 then (decode rest).map (.exit :: ·)
      else match aluOfOpcode o with
        | some (op, isReg) => do
          let s ← operand isReg
          (decode rest).map (.alu ⟨op, d, s⟩ :: ·)
        | none => none
    else if o = 0x95 then (decode rest).map (.exit :: ·)
    else none
  | _ => none

/-! ### Kernel-checked spot checks of the encoder -/

example : Insn.encode (.alu ⟨.add, 3, .imm 0xFFFFFFFF⟩) = [0x07, 0x03, 0, 0, 0xFF, 0xFF, 0xFF, 0xFF] := by decide
example : Insn.encode (.alu ⟨.div, 1, .reg 2⟩) = [0x3f, 0x21, 0, 0, 0, 0, 0, 0] := by decide
example : Insn.encode .exit = [0x95, 0, 0, 0, 0, 0, 0, 0] := by decide
example : run [.lddw 1 7, .lddw 2 0, .alu ⟨.div, 1, .reg 2⟩, .exit] = .fault .divideByZero := by decide
example : run [.lddw 1 7, .alu ⟨.mul, 1, .imm 6⟩, .mov 0 (.reg 1), .exit]
    = .ok [42, 42, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
-- The regression the oracle's first run minimized: `add64 r0, r10; exit`.
example : run [.alu ⟨.add, 0, .reg 10⟩, .exit]
    = .ok [0x200001000, 0x400000000, 0, 0, 0, 0, 0, 0, 0, 0] := by decide

end Sbpf
