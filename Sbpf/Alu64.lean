/-
  Sbpf.Alu64 — the sBPF ALU64 instruction family (ADD / SUB / MUL / DIV / MOD,
  register and immediate forms) as executable Lean semantics, with concrete
  execution tests and unit proofs stated at u64 word size. Closes issue #1.

  Reference behaviour: `solana-sbpf` 0.13.1 `src/interpreter.rs`, SBPF v0/v1
  (the versions where MUL/DIV/MOD are ALU-class opcodes, i.e. `enable_pqr()`
  is false and `swap_sub_reg_imm_operands()` is false):

    ADD64_IMM  dst = dst.wrapping_add(imm as u64)          opcode 0x07
    ADD64_REG  dst = dst.wrapping_add(src)                 opcode 0x0f
    SUB64_IMM  dst = dst.wrapping_sub(imm as u64)          opcode 0x17
    SUB64_REG  dst = dst.wrapping_sub(src)                 opcode 0x1f
    MUL64_IMM  dst = dst.wrapping_mul(imm as u64)          opcode 0x27
    MUL64_REG  dst = dst.wrapping_mul(src)                 opcode 0x2f
    DIV64_IMM  dst = dst / (imm as u64)                    opcode 0x37
    DIV64_REG  src == 0 → DivideByZero, else dst / src     opcode 0x3f
    MOD64_IMM  dst = dst % (imm as u64)                    opcode 0x97
    MOD64_REG  src == 0 → DivideByZero, else dst % src     opcode 0x9f

  `imm` is the instruction's 32-bit immediate, sign-extended to 64 bits
  (`insn.imm` is an `i64` in solana-sbpf; `as u64` keeps the bits).
  For the immediate forms of DIV/MOD, the verifier rejects `imm == 0`
  before execution (`VerifierError::DivisionByZero`); the model reports the
  same case as the `divideByZero` fault, so a zero divisor faults in both
  forms and never silently yields Lean's `x / 0 = 0` or `x % 0 = x`.

  Everything is stated at machine word size (`UInt64`), never `Nat`, per the
  Nat→u64 lowering trap in docs/EVAL-SUMMARY.md. Zero `sorry`, no axioms.

  Honest scope: SBPF v2+ (PQR class, swapped SUB-imm operands) is out of
  scope; so are the ALU32 family, shifts, bitwise ops, NEG and the verifier's
  other checks (e.g. `dst = r10` rejection is modelled by typing: `dst` is a
  `Fin 10`, so the frame pointer can never be an ALU destination).
-/

import Std.Tactic.BVDecide

namespace Sbpf

/-- Faults the ALU64 family can raise. -/
inductive Fault where
  /-- `DIV64_REG` / `MOD64_REG` with `src == 0` (runtime `EbpfError::DivideByZero`),
      or the immediate forms with `imm == 0` (rejected by the verifier). -/
  | divideByZero
  deriving DecidableEq, Repr

/-- The five ALU64 operations covered by issue #1. -/
inductive AluOp where
  | add | sub | mul | div | mod
  deriving DecidableEq, Repr

/-- Sign-extend a 32-bit immediate to 64 bits — `insn.imm as u64` in solana-sbpf. -/
def sext32 (imm : UInt32) : UInt64 :=
  UInt64.ofBitVec (imm.toBitVec.signExtend 64)

/-- One ALU64 operation on two u64 operands. `Except` carries the fault. -/
def aluOp64 : AluOp → UInt64 → UInt64 → Except Fault UInt64
  | .add, a, b => .ok (a + b)
  | .sub, a, b => .ok (a - b)
  | .mul, a, b => .ok (a * b)
  | .div, a, b => if b = 0 then .error .divideByZero else .ok (a / b)
  | .mod, a, b => if b = 0 then .error .divideByZero else .ok (a % b)

/-- Second operand: a register (`r0`–`r10`, the frame pointer may be read)
    or a 32-bit immediate. -/
inductive Operand where
  | reg (src : Fin 11)
  | imm (imm : UInt32)
  deriving DecidableEq, Repr

/-- An ALU64 instruction. `dst : Fin 10` encodes the verifier rule that
    `r10` (the read-only frame pointer) can never be written. -/
structure AluInsn where
  op  : AluOp
  dst : Fin 10
  src : Operand
  deriving DecidableEq, Repr

/-- The register file `r0`–`r10`. -/
abbrev Regs := Fin 11 → UInt64

/-- Write one register (only `r0`–`r9` are writable). -/
def Regs.set (r : Regs) (d : Fin 10) (v : UInt64) : Regs :=
  fun i => if i = d.castSucc then v else r i

/-- Value of the second operand. -/
def Operand.value (r : Regs) : Operand → UInt64
  | .reg s => r s
  | .imm i => sext32 i

/-- Execute one ALU64 instruction on the register file. -/
def AluInsn.exec (i : AluInsn) (r : Regs) : Except Fault Regs :=
  match aluOp64 i.op (r i.dst.castSucc) (i.src.value r) with
  | .ok v => .ok (r.set i.dst v)
  | .error e => .error e

/-- The solana-sbpf opcode byte for an ALU64 instruction (SBPF v0/v1). -/
def AluInsn.opcode (i : AluInsn) : UInt8 :=
  let base : UInt8 := match i.op with
    | .add => 0x07 | .sub => 0x17 | .mul => 0x27 | .div => 0x37 | .mod => 0x97
  match i.src with
  | .imm _ => base
  | .reg _ => base ||| 0x08

/-! ### Unit proofs at u64 word size -/

section Laws
variable (a b c : UInt64)

theorem add_comm64 : aluOp64 .add a b = aluOp64 .add b a := by
  simp [aluOp64, UInt64.add_comm]

theorem add_assoc64 : (a + b) + c = a + (b + c) := UInt64.add_assoc a b c

theorem add_zero64 : aluOp64 .add a 0 = .ok a := by simp [aluOp64]

/-- Wraparound is the semantics, not an error: `u64::MAX + 1 = 0`. -/
theorem add_wraps64 : aluOp64 .add 0xFFFFFFFFFFFFFFFF 1 = .ok 0 := rfl

theorem sub_self64 : aluOp64 .sub a a = .ok 0 := by simp [aluOp64]

theorem sub_zero64 : aluOp64 .sub a 0 = .ok a := by simp [aluOp64]

/-- SUB undoes ADD at word size, even across wraparound. -/
theorem add_sub_cancel64 : (a + b) - b = a := UInt64.add_sub_cancel a b

theorem sub_add_cancel64 : (a - b) + b = a := UInt64.sub_add_cancel a b

/-- `0 - 1` wraps to `u64::MAX`. -/
theorem sub_wraps64 : aluOp64 .sub 0 1 = .ok 0xFFFFFFFFFFFFFFFF := rfl

theorem mul_comm64 : aluOp64 .mul a b = aluOp64 .mul b a := by
  simp [aluOp64, UInt64.mul_comm]

theorem mul_assoc64 : (a * b) * c = a * (b * c) := UInt64.mul_assoc a b c

theorem mul_one64 : aluOp64 .mul a 1 = .ok a := by simp [aluOp64]

theorem mul_zero64 : aluOp64 .mul a 0 = .ok 0 := by simp [aluOp64]

theorem mul_add64 : a * (b + c) = a * b + a * c := UInt64.mul_add

/-- MUL is multiplication mod 2^64. -/
theorem mul_toNat64 : (a * b).toNat = a.toNat * b.toNat % 2 ^ 64 := UInt64.toNat_mul a b

theorem div_by_zero64 : aluOp64 .div a 0 = .error .divideByZero := by simp [aluOp64]

theorem mod_by_zero64 : aluOp64 .mod a 0 = .error .divideByZero := by simp [aluOp64]

theorem div_one64 : aluOp64 .div a 1 = .ok a := by simp [aluOp64, UInt64.div_one]

/-- DIV is unsigned floor division (no rounding toward zero subtleties). -/
theorem div_toNat64 (hb : b ≠ 0) :
    ∃ q, aluOp64 .div a b = .ok q ∧ q.toNat = a.toNat / b.toNat :=
  ⟨a / b, by simp [aluOp64, hb], UInt64.toNat_div a b⟩

theorem mod_toNat64 (hb : b ≠ 0) :
    ∃ m, aluOp64 .mod a b = .ok m ∧ m.toNat = a.toNat % b.toNat :=
  ⟨a % b, by simp [aluOp64, hb], UInt64.toNat_mod a b⟩

/-- The remainder is strictly below a nonzero divisor. -/
theorem mod_lt64 (hb : b ≠ 0) : a % b < b := by
  apply UInt64.mod_lt
  rw [UInt64.lt_iff_toNat_lt]
  have : b.toNat ≠ 0 := fun h => hb (UInt64.toNat_inj.mp (by simpa using h))
  simp; omega

/-- The quotient never exceeds the dividend. -/
theorem div_le_self64 : a / b ≤ a := by
  rw [UInt64.le_iff_toNat_le, UInt64.toNat_div]
  exact Nat.div_le_self _ _

/-- Euclidean identity at u64: `(a / b) * b + a % b = a`, with no overflow. -/
theorem div_mul_add_mod64 : (a / b) * b + a % b = a := by
  apply UInt64.toNat_inj.mp
  rw [UInt64.toNat_add, UInt64.toNat_mul, UInt64.toNat_div, UInt64.toNat_mod]
  have hlt := UInt64.toNat_lt a
  have hle : a.toNat / b.toNat * b.toNat ≤ a.toNat := Nat.div_mul_le_self _ _
  rw [Nat.mod_eq_of_lt (by omega : a.toNat / b.toNat * b.toNat < 2 ^ 64)]
  rw [Nat.mod_eq_of_lt (by have := Nat.div_add_mod a.toNat b.toNat; rw [Nat.mul_comm] at this; omega)]
  have := Nat.div_add_mod a.toNat b.toNat
  rw [Nat.mul_comm] at this
  exact this

end Laws

/-! ### Immediate sign-extension -/

theorem sext32_zero : sext32 0 = 0 := rfl
theorem sext32_one : sext32 1 = 1 := rfl
/-- `imm = -1` is `u64::MAX`, so `ADD64_IMM dst, -1` decrements. -/
theorem sext32_neg_one : sext32 0xFFFFFFFF = 0xFFFFFFFFFFFFFFFF := rfl
theorem sext32_int_max : sext32 0x7FFFFFFF = 0x7FFFFFFF := rfl
theorem sext32_int_min : sext32 0x80000000 = 0xFFFFFFFF80000000 := rfl

/-- A nonzero immediate never sign-extends to zero, so the immediate forms
    of DIV/MOD fault exactly when the encoded immediate is zero. -/
theorem sext32_eq_zero_iff (i : UInt32) : sext32 i = 0 ↔ i = 0 := by
  constructor
  · intro h
    have h1 : (i.toBitVec.signExtend 64).toNat = 0 := by
      have := congrArg UInt64.toNat h
      simpa [sext32] using this
    rw [BitVec.toNat_signExtend, BitVec.toNat_setWidth] at h1
    have hlt : i.toBitVec.toNat < 2 ^ 32 := i.toBitVec.isLt
    have h0 : i.toBitVec.toNat = 0 := by
      split at h1 <;> omega
    apply UInt32.toBitVec_inj.mp
    apply BitVec.eq_of_toNat_eq
    simpa using h0
  · rintro rfl; rfl

/-- ADD with immediate -1 is SUB 1 (two's complement at word size). -/
theorem add_neg_one_eq_sub_one (a : UInt64) :
    aluOp64 .add a (sext32 0xFFFFFFFF) = aluOp64 .sub a 1 := by
  have h : a + 0xFFFFFFFFFFFFFFFF = a - 1 := by bv_decide
  simp only [aluOp64, sext32_neg_one, h]

/-! ### Register-file facts -/

theorem Regs.set_same (r : Regs) (d : Fin 10) (v : UInt64) : r.set d v d.castSucc = v := by
  simp [Regs.set]

theorem Regs.set_other (r : Regs) (d : Fin 10) (v : UInt64) (i : Fin 11)
    (h : i ≠ d.castSucc) : r.set d v i = r i := by
  simp [Regs.set, h]

/-- The frame pointer `r10` is never changed by an ALU64 instruction. -/
theorem exec_preserves_r10 (i : AluInsn) (r r' : Regs) (h : i.exec r = .ok r') :
    r' 10 = r 10 := by
  unfold AluInsn.exec at h
  split at h
  · cases h
    apply Regs.set_other
    intro hc
    have := congrArg Fin.val hc
    simp at this; omega
  · cases h

/-- An ALU64 instruction changes only its destination register. -/
theorem exec_frame (i : AluInsn) (r r' : Regs) (h : i.exec r = .ok r') (j : Fin 11)
    (hj : j ≠ i.dst.castSucc) : r' j = r j := by
  unfold AluInsn.exec at h
  split at h
  · cases h; exact Regs.set_other _ _ _ _ hj
  · cases h

/-- A register-form DIV/MOD faults iff the source register holds zero. -/
theorem exec_div_reg_faults_iff (d : Fin 10) (s : Fin 11) (r : Regs) :
    (AluInsn.exec ⟨.div, d, .reg s⟩ r = .error .divideByZero) ↔ r s = 0 := by
  unfold AluInsn.exec
  simp only [Operand.value, aluOp64]
  by_cases h : r s = 0 <;> simp [h]

theorem exec_mod_reg_faults_iff (d : Fin 10) (s : Fin 11) (r : Regs) :
    (AluInsn.exec ⟨.mod, d, .reg s⟩ r = .error .divideByZero) ↔ r s = 0 := by
  unfold AluInsn.exec
  simp only [Operand.value, aluOp64]
  by_cases h : r s = 0 <;> simp [h]

/-- Opcode bytes match solana-sbpf's `ebpf::*64_{IMM,REG}` constants. -/
theorem opcodes_match_sbpf :
    (AluInsn.opcode ⟨.add, 0, .imm 0⟩, AluInsn.opcode ⟨.add, 0, .reg 0⟩,
     AluInsn.opcode ⟨.sub, 0, .imm 0⟩, AluInsn.opcode ⟨.sub, 0, .reg 0⟩,
     AluInsn.opcode ⟨.mul, 0, .imm 0⟩, AluInsn.opcode ⟨.mul, 0, .reg 0⟩,
     AluInsn.opcode ⟨.div, 0, .imm 0⟩, AluInsn.opcode ⟨.div, 0, .reg 0⟩,
     AluInsn.opcode ⟨.mod, 0, .imm 0⟩, AluInsn.opcode ⟨.mod, 0, .reg 0⟩)
    = (0x07, 0x0f, 0x17, 0x1f, 0x27, 0x2f, 0x37, 0x3f, 0x97, 0x9f) := rfl

/-! ### Concrete execution tests (checked by the kernel on every build) -/

/-- A register file holding `r_i = i * 1000` and `r10 = 0x2_0000_1000`. -/
def demoRegs : Regs := fun i => if i = 10 then 0x200001000 else (i.val * 1000).toUInt64

private def run (i : AluInsn) (k : Fin 11) : Except Fault UInt64 :=
  (i.exec demoRegs).map (· k)

example : run ⟨.add, 1, .reg 2⟩ 1 = .ok 3000 := rfl
example : run ⟨.add, 1, .imm 0xFFFFFFFF⟩ 1 = .ok 999 := rfl
example : run ⟨.sub, 3, .reg 4⟩ 3 = .ok 0xFFFFFFFFFFFFFC18 := rfl
example : run ⟨.sub, 3, .imm 7⟩ 3 = .ok 2993 := rfl
example : run ⟨.mul, 2, .reg 3⟩ 2 = .ok 6000000 := rfl
example : run ⟨.mul, 2, .imm 0xFFFFFFFE⟩ 2 = .ok 0xFFFFFFFFFFFFF060 := rfl
example : run ⟨.div, 9, .reg 2⟩ 9 = .ok 4 := rfl
example : run ⟨.div, 9, .imm 4⟩ 9 = .ok 2250 := rfl
-- DIV64_IMM with a negative immediate divides by a huge unsigned number.
example : run ⟨.div, 9, .imm 0xFFFFFFFF⟩ 9 = .ok 0 := rfl
example : run ⟨.mod, 9, .reg 4⟩ 9 = .ok 1000 := rfl
example : run ⟨.mod, 7, .imm 3⟩ 7 = .ok 1 := rfl
-- Division by zero faults (r0 = 0 in demoRegs), in both forms.
example : run ⟨.div, 5, .reg 0⟩ 5 = .error .divideByZero := rfl
example : run ⟨.mod, 5, .reg 0⟩ 5 = .error .divideByZero := rfl
example : run ⟨.div, 5, .imm 0⟩ 5 = .error .divideByZero := rfl
example : run ⟨.mod, 5, .imm 0⟩ 5 = .error .divideByZero := rfl
-- The frame pointer may be read as a source.
example : run ⟨.add, 0, .reg 10⟩ 0 = .ok 0x200001000 := rfl

end Sbpf
