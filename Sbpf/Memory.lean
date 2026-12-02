/-
  Sbpf.Memory — the sBPF virtual memory regions (program / stack / heap /
  input) as distinct address ranges, with bounds theorems. Closes issue #2.

  Reference: `solana-sbpf` 0.13.1, `src/ebpf.rs` + `src/memory_region.rs`.
  The upper 32 bits of a virtual address select the region, the lower 32 bits
  are the offset inside it (`VIRTUAL_ADDRESS_BITS = 32`,
  `MM_REGION_SIZE = 1 << 32`):

    program (rodata + bytecode, SBPF v0–v2)  MM_RODATA_START = 0x1_0000_0000   read-only
    stack                                    MM_STACK_START  = 0x2_0000_0000   writable
    heap                                     MM_HEAP_START   = 0x3_0000_0000   writable
    input  (serialized accounts + ix data)   MM_INPUT_START  = 0x4_0000_0000   writable

  `MemoryRegion::vm_to_host` accepts an access of `len` bytes at `vm_addr`
  iff `vm_addr ≥ region.vm_addr`, `offset.checked_add(len)` does not overflow,
  and `offset + len ≤ region.len` (and the region is writable for stores);
  anything else is an `AccessViolation`. `translate` below is that check,
  with the sum computed exactly in `Nat` so that no u64 wraparound can make an
  out-of-bounds access look in-bounds (`naive_u64_check_unsound` shows the
  wraparound corner the exact check closes).

  Inputs and outputs are u64 words; zero `sorry`, no axioms.

  Honest scope: the stack is modelled contiguous — SBPF v0/v1 "stack frame
  gaps" (`vm_gap_shift`) are not modelled, so this is the gap-free layout
  (as with dynamic stack frames). Region 0 (`MM_BYTECODE_START`, SBPF v3) is
  unmapped here. Only the bounds/permission check is modelled, not the bytes.
-/

namespace Sbpf.Mem

deriving instance DecidableEq for Except

/-- The four mapped regions. -/
inductive Region where
  | program | stack | heap | input
  deriving DecidableEq, Repr

/-- Region index = upper 32 bits of the virtual address. -/
def Region.index : Region → Nat
  | .program => 1 | .stack => 2 | .heap => 3 | .input => 4

/-- `MM_REGION_SIZE`. -/
abbrev regionSize : Nat := 0x100000000

/-- Region start address (`MM_*_START`). -/
def Region.base (r : Region) : Nat := r.index * regionSize

def Region.writable : Region → Bool
  | .program => false | _ => true

theorem base_program : Region.program.base = 0x100000000 := rfl
theorem base_stack   : Region.stack.base   = 0x200000000 := rfl
theorem base_heap    : Region.heap.base    = 0x300000000 := rfl
theorem base_input   : Region.input.base   = 0x400000000 := rfl

/-- A concrete memory layout: the mapped length of each region (≤ 4 GiB). -/
structure Layout where
  len : Region → UInt64
  len_le : ∀ r, (len r).toNat ≤ 0x100000000

inductive Access where
  | load | store
  deriving DecidableEq, Repr

/-- `EbpfError::AccessViolation(access, vm_addr, len, region_name)`. -/
structure AccessViolation where
  access : Access
  addr   : UInt64
  len    : UInt64
  deriving DecidableEq, Repr

/-- Which region an address selects, by its upper 32 bits. -/
def regionOf (addr : UInt64) : Option Region :=
  match addr.toNat / regionSize with
  | 1 => some .program
  | 2 => some .stack
  | 3 => some .heap
  | 4 => some .input
  | _ => none

/-- Byte `a` is mapped by region `r` under layout `L`. -/
def InRegion (L : Layout) (r : Region) (a : Nat) : Prop :=
  r.base ≤ a ∧ a < r.base + (L.len r).toNat

/-- Translate an access of `len` bytes at `addr`: either the region and the
    in-region offset, or an access violation. -/
def translate (L : Layout) (acc : Access) (addr len : UInt64) :
    Except AccessViolation (Region × UInt64) :=
  match regionOf addr with
  | none => .error ⟨acc, addr, len⟩
  | some r =>
    if acc = .store ∧ r.writable = false then .error ⟨acc, addr, len⟩
    else if addr.toNat - r.base + len.toNat ≤ (L.len r).toNat then
      .ok (r, (addr.toNat - r.base).toUInt64)
    else .error ⟨acc, addr, len⟩

/-! ### Region arithmetic -/

theorem regionOf_some {addr : UInt64} {r : Region} (h : regionOf addr = some r) :
    r.base ≤ addr.toNat ∧ addr.toNat < r.base + regionSize := by
  unfold regionOf at h
  split at h <;> (try cases h) <;>
    (rename_i hq; simp only [Region.base, Region.index, regionSize] at *; omega)

theorem regionOf_base_add (r : Region) (off : Nat) (hoff : off < regionSize) :
    regionOf (r.base + off).toUInt64 = some r := by
  simp only [regionSize] at hoff
  have hlt : r.base + off < 2 ^ 64 := by
    cases r <;> simp only [Region.base, Region.index, regionSize] <;> omega
  unfold regionOf
  rw [Nat.toUInt64_eq, UInt64.toNat_ofNat', Nat.mod_eq_of_lt hlt]
  have hdiv : (r.base + off) / regionSize = r.index := by
    simp only [Region.base, regionSize]
    rw [Nat.add_comm, Nat.add_mul_div_right _ _ (by decide), Nat.div_eq_of_lt hoff, Nat.zero_add]
  rw [hdiv]; cases r <;> rfl

/-- The four regions occupy pairwise-disjoint address ranges. -/
theorem regions_disjoint (L : Layout) {r₁ r₂ : Region} (hne : r₁ ≠ r₂) (a : Nat) :
    InRegion L r₁ a → ¬ InRegion L r₂ a := by
  intro h₁ h₂
  have l₁ := L.len_le r₁
  have l₂ := L.len_le r₂
  unfold InRegion at h₁ h₂
  cases r₁ <;> cases r₂ <;> simp only [Region.base, Region.index, regionSize] at * <;>
    first | exact hne rfl | omega

/-! ### Bounds theorems -/

/-- Every successful access lies entirely inside the region it resolved to,
    and the returned offset is exact. -/
theorem translate_ok_inside {L : Layout} {acc : Access} {addr len off : UInt64} {r : Region}
    (h : translate L acc addr len = .ok (r, off)) :
    r.base ≤ addr.toNat ∧
    addr.toNat + len.toNat ≤ r.base + (L.len r).toNat ∧
    off.toNat = addr.toNat - r.base := by
  unfold translate at h
  split at h
  · cases h
  · rename_i r' hr
    have hb := regionOf_some hr
    have hl := L.len_le r'
    split at h
    · cases h
    · split at h
      · cases h
        rename_i hfit
        refine ⟨hb.1, by omega, ?_⟩
        simp only [Nat.toUInt64_eq, UInt64.toNat_ofNat']
        exact Nat.mod_eq_of_lt (by have := L.len_le r; omega)
      · cases h

/-- No silent cross-region access: every byte of a successful access is
    mapped by the resolved region, and by no other region. -/
theorem translate_no_cross_region {L : Layout} {acc : Access} {addr len off : UInt64}
    {r : Region} (h : translate L acc addr len = .ok (r, off))
    (a : Nat) (ha : addr.toNat ≤ a ∧ a < addr.toNat + len.toNat) :
    InRegion L r a ∧ ∀ r', r' ≠ r → ¬ InRegion L r' a := by
  obtain ⟨h1, h2, -⟩ := translate_ok_inside h
  have hin : InRegion L r a := ⟨by omega, by omega⟩
  exact ⟨hin, fun r' hne hr' => regions_disjoint L hne a hr' hin⟩

/-- A successful access never wraps around the top of the address space. -/
theorem translate_no_wrap {L : Layout} {acc : Access} {addr len off : UInt64} {r : Region}
    (h : translate L acc addr len = .ok (r, off)) :
    addr.toNat + len.toNat < 2 ^ 64 := by
  obtain ⟨-, h2, -⟩ := translate_ok_inside h
  have := L.len_le r
  cases r <;> simp only [Region.base, Region.index, regionSize] at h2 <;> omega

/-- Every access either lands inside its region or faults. -/
theorem translate_inside_or_faults (L : Layout) (acc : Access) (addr len : UInt64) :
    (∃ r off, translate L acc addr len = .ok (r, off) ∧
      r.base ≤ addr.toNat ∧ addr.toNat + len.toNat ≤ r.base + (L.len r).toNat) ∨
    translate L acc addr len = .error ⟨acc, addr, len⟩ := by
  cases hT : translate L acc addr len with
  | ok p =>
    obtain ⟨r, off⟩ := p
    obtain ⟨h1, h2, -⟩ := translate_ok_inside hT
    exact Or.inl ⟨r, off, rfl, h1, h2⟩
  | error e =>
    right
    unfold translate at hT
    split at hT
    · exact hT.symm
    · split at hT
      · exact hT.symm
      · split at hT
        · cases hT
        · exact hT.symm

/-- Completeness: an in-bounds, permitted access succeeds. -/
theorem translate_ok_of_inside (L : Layout) (acc : Access) (r : Region) (addr len : UInt64)
    (hperm : acc = .store → r.writable = true)
    (hlo : r.base ≤ addr.toNat)
    (hhi : addr.toNat + len.toNat ≤ r.base + (L.len r).toNat)
    (hlen : 0 < len.toNat ∨ addr.toNat < r.base + regionSize) :
    translate L acc addr len = .ok (r, (addr.toNat - r.base).toUInt64) := by
  have hl := L.len_le r
  have hr : regionOf addr = some r := by
    have hoff : addr.toNat - r.base < regionSize := by simp only [regionSize] at *; omega
    have := regionOf_base_add r (addr.toNat - r.base) hoff
    rwa [show r.base + (addr.toNat - r.base) = addr.toNat by omega,
         Nat.toUInt64_eq, UInt64.ofNat_toNat] at this
  unfold translate
  rw [hr]
  simp only
  have hp : ¬ (acc = .store ∧ r.writable = false) := by
    rintro ⟨hs, hw⟩; have := hperm hs; simp_all
  have hfit : addr.toNat - r.base + len.toNat ≤ (L.len r).toNat := by omega
  simp only [hp, hfit, ↓reduceIte]

/-- Stores to the read-only program region always fault. -/
theorem store_program_faults (L : Layout) (addr len : UInt64)
    (h : regionOf addr = some .program) :
    translate L .store addr len = .error ⟨.store, addr, len⟩ := by
  unfold translate; rw [h]; simp [Region.writable]

/-- Addresses below `MM_RODATA_START` (incl. the null page) are unmapped. -/
theorem low_addresses_fault (L : Layout) (acc : Access) (addr len : UInt64)
    (h : addr.toNat < 0x100000000) :
    translate L acc addr len = .error ⟨acc, addr, len⟩ := by
  have : regionOf addr = none := by
    unfold regionOf
    rw [Nat.div_eq_of_lt (by simpa using h)]
    rfl
  unfold translate; rw [this]

/-- The wraparound corner: checking `offset + len ≤ region_len` in wrapping
    u64 arithmetic (instead of `checked_add`, or exactly as `translate` does)
    would accept an 8-byte-wide-open access far past the end of the stack. -/
def naiveU64Check (L : Layout) (r : Region) (addr len : UInt64) : Bool :=
  (addr - r.base.toUInt64) + len ≤ L.len r

theorem naive_u64_check_unsound :
    ∃ (L : Layout) (addr len : UInt64),
      naiveU64Check L .stack addr len = true ∧
      regionOf addr = some .stack ∧
      translate L .load addr len = .error ⟨.load, addr, len⟩ :=
  ⟨⟨fun _ => 0x1000, fun r => by cases r <;> decide⟩,
   0x200000010, 0xFFFFFFFFFFFFFFF8, by decide, by decide, by decide⟩

/-! ### Concrete boundary tests (first / last byte, one past the end) -/

/-- A typical layout: 4 KiB program, 256 KiB stack (64 × 4 KiB frames),
    32 KiB heap, 10 KiB input. -/
def demo : Layout where
  len := fun
    | .program => 0x1000 | .stack => 0x40000 | .heap => 0x8000 | .input => 0x2800
  len_le := by intro r; cases r <;> decide

private def ok? (acc : Access) (addr len : UInt64) : Bool :=
  match translate demo acc addr len with
  | .ok _ => true
  | .error _ => false

-- program: first byte, last byte, one past the end; stores always fault
example : ok? .load 0x100000000 1 = true  := by decide
example : ok? .load 0x100000FFF 1 = true  := by decide
example : ok? .load 0x100001000 1 = false := by decide
example : ok? .load 0x100000FF8 8 = true  := by decide
example : ok? .load 0x100000FF9 8 = false := by decide
example : ok? .store 0x100000000 1 = false := by decide
-- stack
example : ok? .store 0x200000000 1 = true  := by decide
example : ok? .store 0x20003FFFF 1 = true  := by decide
example : ok? .store 0x200040000 1 = false := by decide
example : ok? .load  0x20003FFF8 8 = true  := by decide
-- heap
example : ok? .store 0x300000000 1 = true  := by decide
example : ok? .store 0x300007FFF 1 = true  := by decide
example : ok? .store 0x300008000 1 = false := by decide
-- input
example : ok? .load 0x400000000 1 = true  := by decide
example : ok? .load 0x4000027FF 1 = true  := by decide
example : ok? .load 0x400002800 1 = false := by decide
-- an access straddling the end of the stack into the gap faults
example : ok? .load 0x20003FFFC 8 = false := by decide
-- unmapped: null page, region 0, region 5, the top of the address space
example : ok? .load 0 1 = false := by decide
example : ok? .load 0xFFFFFFFF 1 = false := by decide
example : ok? .load 0x500000000 1 = false := by decide
example : ok? .load 0xFFFFFFFFFFFFFFFF 1 = false := by decide
-- offsets are exact
example : translate demo .load 0x300000010 4 = .ok (.heap, 0x10) := by decide

end Sbpf.Mem
