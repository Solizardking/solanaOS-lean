/-
  jit-difftest (Lean side) — differential harness for the JIT track.

  Loads an sBPF ELF (upstream lean-svm's Counter), then:
    1. compiles it with the Lean JIT (`compileProgram`) and prints the same
       size/FNV-1a digest upstream's conformance oracle prints;
    2. executes it under the executable sBPF semantics (`runFuel`) on a
       one-account input buffer built byte-for-byte the way the Rust
       engine's `serialize_parameters` builds it, and prints the observable
       result: exit code, `r0`, and the counter account's post-state.

  The Rust side (../rust) executes the same ELF + input through the
  natively-compiled JIT and prints the same observables; run.sh compares.

  Reference-semantics note: until solana-lean's own Phase 0 semantics land,
  the semantics here are upstream's `SbpfSem` — the JIT's own source
  semantics. That makes this a semantics-vs-JIT differential (does the
  compiled code refine the semantics it was proved against, on a real
  program?), not yet an independent-implementation differential. Labelled
  as such in RESULTS.md.
-/

import LeanSvmJit.Sbpf
import LeanSvmJit.SbpfSem
import LeanSvmJit.Jit

open LeanSvmJit.Sbpf LeanSvmJit.Jit

/-- FNV-1a 64-bit digest — the standard algorithm, matching the fingerprint
    upstream's conformance oracle (`LeanSvmJit.Conformance.fnv1a64`) prints.
    (Imported modules are kept minimal on purpose: the root `LeanSvmJit`
    module also pulls in upstream's own `main`.) -/
def fnv1a64 (bs : ByteArray) : UInt64 := Id.run do
  let mut h : UInt64 := 0xcbf29ce484222325
  for i in [0:bs.size] do
    h := (h ^^^ (bs.get! i).toUInt64) * 0x100000001b3
  return h

/-- A `UInt64` as 16 lowercase hex digits. -/
def u64ToHex (v : UInt64) : String := Id.run do
  let hexDigit (n : UInt8) : Char :=
    if n < 10 then Char.ofNat (48 + n.toNat) else Char.ofNat (87 + n.toNat)
  let mut s := ""
  for i in [0:16] do
    let sh : UInt64 := ((15 - i) * 4).toUInt64
    let nib : UInt8 := ((v >>> sh) &&& 0xF).toUInt8
    s := s.push (hexDigit nib)
  return s

/-- `n` zero bytes. -/
def zeros (n : Nat) : ByteArray := ⟨Array.replicate n 0⟩

/-- A 32-byte array filled with one byte (test keys / program id). -/
def filled32 (b : UInt8) : ByteArray := ⟨Array.replicate 32 b⟩

/-- Append a `UInt32` little-endian. -/
def pushU32LE (b : ByteArray) (v : UInt32) : ByteArray :=
  b.push (v &&& 0xFF).toUInt8 |>.push ((v >>> 8) &&& 0xFF).toUInt8
   |>.push ((v >>> 16) &&& 0xFF).toUInt8 |>.push ((v >>> 24) &&& 0xFF).toUInt8

/-- Append a `UInt64` little-endian. -/
def pushU64LE (b : ByteArray) (v : UInt64) : ByteArray :=
  let b := b.push (v &&& 0xFF).toUInt8
  let b := b.push ((v >>> 8) &&& 0xFF).toUInt8
  let b := b.push ((v >>> 16) &&& 0xFF).toUInt8
  let b := b.push ((v >>> 24) &&& 0xFF).toUInt8
  let b := b.push ((v >>> 32) &&& 0xFF).toUInt8
  let b := b.push ((v >>> 40) &&& 0xFF).toUInt8
  let b := b.push ((v >>> 48) &&& 0xFF).toUInt8
  b.push ((v >>> 56) &&& 0xFF).toUInt8

/-- A `UInt64` as 8 little-endian bytes. -/
def u64le (v : UInt64) : ByteArray := pushU64LE ByteArray.empty v

/-- Offset of the account's data inside the serialized input buffer
    (8 count + 8 header + 32 key + 32 owner + 8 lamports + 8 data-len). -/
def dataOff : Nat := 96

/-- Serialize the one-account input buffer exactly as the Rust engine's
    `serialize_parameters` (crates/lean-svm-jit/src/memory.rs) does:
    count, per-account header/key/owner/lamports/data + 10 KiB realloc
    space + 8-byte alignment + rent epoch, then ix data and program id. -/
def buildInput (progId key : ByteArray) (lamports : UInt64)
    (data ix : ByteArray) : ByteArray :=
  let b := pushU64LE ByteArray.empty 1            -- one account
  let b := b.push 0xFF                            -- non-duplicate sentinel
  let b := b.push 0                               -- is_signer = false
  let b := b.push 1                               -- is_writable = true
  let b := b.push 0                               -- executable = false
  let b := pushU32LE b data.size.toUInt32         -- original_data_len
  let b := b ++ key                               -- key (32)
  let b := b ++ progId                            -- owner (32) = program id
  let b := pushU64LE b lamports
  let b := pushU64LE b data.size.toUInt64
  let b := b ++ data
  let b := b ++ zeros (10 * 1024)                 -- realloc space
  let b := b ++ zeros ((8 - b.size % 8) % 8)      -- align to 8
  let b := pushU64LE b 0                          -- rent_epoch
  let b := pushU64LE b ix.size.toUInt64
  let b := b ++ ix
  b ++ progId                                     -- program id (32)

def run (path : String) : IO UInt32 := do
  let bytes ← IO.FS.readBinFile path
  let elf ← match parseElf bytes with
    | .error e => IO.eprintln s!"parseElf error: {repr e}"; return 1
    | .ok elf => pure elf
  let prog ← match verifyProgram elf.version elf.text elf.entryPc with
    | .error e => IO.eprintln s!"verifyProgram error: {repr e}"; return 2
    | .ok prog => pure prog
  -- (1) JIT compile digest (same digest upstream's conformance oracle prints)
  let eager := compileProgram prog
  IO.println s!"eager_bytes={eager.bytes.size} eager_fnv={u64ToHex (fnv1a64 eager.bytes)}"
  -- (2) Semantics execution: Counter account holds 41, instruction = Increment (op 1)
  let progId := filled32 0xC0
  let key := filled32 0xAC
  let input := buildInput progId key 1000000 (u64le 41) ⟨#[1]⟩
  let mem : GuestMem :=
    { rodata := { vaddr := elf.rodataVaddr, data := elf.rodata, writable := false }
      stack  := { vaddr := 0x200000000, data := zeros (64 * 4096), writable := true }
      heap   := { vaddr := 0x300000000, data := zeros (32 * 1024), writable := true }
      input  := { vaddr := 0x400000000, data := input, writable := true } }
  let regs := (Array.replicate 11 (0 : UInt64)).set! 1 0x400000000
    |>.set! 10 (0x200000000 + 4096)
  let st : VmState :=
    { regs := regs, pc := prog.entryPc, cu := 200000, frames := #[], mem := mem }
  match runFuel prog defaultSyscallHandler 100000 st with
  | .halt code st' =>
    IO.println s!"sem_exit={code.toUInt32} sem_r0={st'.getReg 0} sem_counter={readU64LE st'.mem.input.data dataOff}"
    return 0
  | .cont _ =>
    IO.eprintln "runFuel returned .cont (unreachable by construction)"
    return 3

def main (args : List String) : IO UInt32 :=
  match args with
  | [path] => run path
  | _ => do IO.println "Usage: jit-difftest <program.so>"; return 64
