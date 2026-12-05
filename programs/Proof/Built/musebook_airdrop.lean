import Spec.Sbpf

/-! musebook_airdrop.so: the build the theorems about `musebook_airdrop` are about (scripts/spec-gen.mjs). -/

namespace Spec.Built

def musebook_airdrop : Prog where
  code := #[
    0x0000000000001279, 0x0000000301df02a5, 0x00000000000013bf, 0x0000000800000307, 
    0x0000000000081471, 0x000000ff00030415, 0x00000000000014bf, 0x0000001000000407, 
    0x0000000000050005, 0x0000000000581479, 0x0000286700000407, 0xfffffff800000457, 
    0x000000000000430f, 0x00000000000034bf, 0x0000000000004371, 0x000000ff00030315, 
    0x00000000000043bf, 0x0000000800000307, 0x0000000000040005, 0x0000000000504379, 
    0x0000286700000307, 0xfffffff800000357, 0x000000000000430f, 0x0000000000003671, 
    0x000000ff00030615, 0x00000000000036bf, 0x0000000800000607, 0x0000000000040005, 
    0x0000000000503679, 0x0000286700000607, 0xfffffff800000657, 0x000000000000360f, 
    0xfffffffd00000207, 0x00000000000c0215, 0x0000000000006771, 0x000000ff00030715, 
    0x00000000000067bf, 0x0000000800000707, 0x0000000000040005, 0x0000000000506779, 
    0x0000286700000707, 0xfffffff800000757, 0x000000000000670f, 0xffffffff00000207, 
    0x00000000000076bf, 0x00000000fff30005, 0x0000000000006279, 0x0000000000081771, 
    0x000000ff00030715, 0x0000000000000118, 0x0000000400000000, 0x0000000001ab0005, 
    0x0000000000004771, 0x000000ff00030715, 0x0000000000000118, 0x0000000400000000, 
    0x0000000001a60005, 0x0000000000003771, 0x000000ff00030715, 0x0000000000000118, 
    0x0000000400000000, 0x0000000001a10005, 0x0000000100030235, 0x0000000000000118, 
    0x0000000300000000, 0x00000000019d0005, 0x00000000000067bf, 0x0000000800000707, 
    0x000000000000270f, 0x0000000000086871, 0x00000000014b0815, 0x0000000100b60815, 
    0x0000000200030815, 0x0000000000000118, 0x0000000300000000, 0x0000000001930005, 
    0x0000000000013871, 0x0000000000ad0815, 0x0000000000023871, 0x0000000000030855, 
    0x0000000000000118, 0x0000000400000000, 0x00000000018c0005, 0x00000000000a1871, 
    0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 0x0000000001870005, 
    0x0000000000024871, 0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 
    0x0000000001820005, 0x0000000000301879, 0x0000000000007979, 0x0000000000381079, 
    0x00000000fff80a7b, 0x0000000000087079, 0x00000000fff00a7b, 0x0000000000401079, 
    0x00000000ffe80a7b, 0x0000000000107079, 0x00000000ffe00a7b, 0x0000000000481079, 
    0x00000000ffd80a7b, 0x0000000000187079, 0x00000000ffd00a7b, 0x00000000000098af, 
    0x00000000fff8a979, 0x00000000fff0a579, 0x00000000000059af, 0x00000000000080bf, 
    0x000000000000904f, 0x00000000fff80a7b, 0x00000000ffe8a979, 0x00000000ffe0a579, 
    0x00000000000059af, 0x00000000ffd8a879, 0x00000000ffd0a579, 0x00000000000058af, 
    0x000000000000894f, 0x00000000fff8a879, 0x000000000000984f, 0x0000000001600855, 
    0x0000000000581879, 0x0000004000030815, 0x0000000000000118, 0x0000000400000000, 
    0x00000000015e0005, 0x0000000000284879, 0x0000000000007979, 0x0000000000304079, 
    0x00000000fff00a7b, 0x0000000000087079, 0x00000000ffe80a7b, 0x0000000000384079, 
    0x00000000ffe00a7b, 0x0000000000107079, 0x00000000ffd80a7b, 0x0000000000404079, 
    0x00000000ffd00a7b, 0x0000000000187079, 0x00000000fff80a7b, 0x00000000000098af, 
    0x00000000fff0a979, 0x00000000ffe8a579, 0x00000000000059af, 0x00000000000080bf, 
    0x000000000000904f, 0x00000000fff00a7b, 0x00000000ffe0a979, 0x00000000ffd8a579, 
    0x00000000000059af, 0x00000000ffd0a879, 0x00000000fff8a579, 0x00000000000058af, 
    0x000000000000894f, 0x00000000fff0a879, 0x000000000000984f, 0x00000000013c0855, 
    0x0000000000504879, 0x0000005000030815, 0x0000000000000118, 0x0000000400000000, 
    0x00000000013a0005, 0x0000000000584879, 0x0000000000101979, 0x0000000000604079, 
    0x00000000ffe80a7b, 0x0000000000181079, 0x00000000ffe00a7b, 0x0000000000684079, 
    0x00000000ffd80a7b, 0x0000000000201079, 0x00000000ffd00a7b, 0x0000000000704079, 
    0x00000000fff80a7b, 0x0000000000281079, 0x00000000fff00a7b, 0x00000000000098af, 
    0x00000000ffe8a979, 0x00000000ffe0a579, 0x00000000000059af, 0x00000000000080bf, 
    0x000000000000904f, 0x00000000ffe80a7b, 0x00000000ffd8a979, 0x00000000ffd0a579, 
    0x00000000000059af, 0x00000000fff8a879, 0x00000000fff0a579, 0x00000000000058af, 
    0x000000000000894f, 0x00000000ffe8a879, 0x000000000000984f, 0x0000000000030815, 
    0x0000000000000118, 0x0000000400000000, 0x0000000001180005, 0x0000000000784879, 
    0x0000000000083979, 0x0000000000804079, 0x00000000ffe00a7b, 0x0000000000103079, 
    0x00000000ffd80a7b, 0x0000000000884079, 0x00000000ffd00a7b, 0x0000000000183079, 
    0x00000000fff80a7b, 0x0000000000904079, 0x00000000fff00a7b, 0x0000000000203079, 
    0x00000000ffe80a7b, 0x00000000000098af, 0x00000000ffe0a979, 0x00000000ffd8a579, 
    0x00000000000059af, 0x00000000000080bf, 0x000000000000904f, 0x00000000ffe00a7b, 
    0x00000000ffd0a979, 0x00000000fff8a579, 0x00000000000059af, 0x00000000fff0a879, 
    0x00000000ffe8a579, 0x00000000000058af, 0x000000000000894f, 0x00000000ffe0a879, 
    0x000000000000984f, 0x0000000000f60855, 0x0000000000a04879, 0x0000000000df0855, 
    0x0000000000984879, 0x0000000000501979, 0x00000000000d982d, 0x0000000000483079, 
    0x00000000ffd80a7b, 0x000000000000891f, 0x000000000000080f, 0x00000000000380bd, 
    0x0000000000000018, 0x0000001800000000, 0x0000000000000095, 0x000000000050917b, 
    0x000000000048837b, 0x0000000100a0047a, 0x00000000000000b7, 0x0000000000000095, 
    0x0000000000000018, 0x0000000600000000, 0x0000000000000095, 0x0000000000000018, 
    0x0000000800000000, 0x0000000000000095, 0x0000002900030235, 0x0000000000000118, 
    0x0000000300000000, 0x0000000000dd0005, 0x0000000000013871, 0x0000000000030855, 
    0x0000000000000118, 0x0000000800000000, 0x0000000000d80005, 0x0000000000301879, 
    0x0000000000007979, 0x0000000000381079, 0x00000000ffd00a7b, 0x0000000000087079, 
    0x00000000fff80a7b, 0x0000000000401079, 0x00000000fff00a7b, 0x0000000000107079, 
    0x00000000ffe80a7b, 0x0000000000481079, 0x00000000ffe00a7b, 0x0000000000187079, 
    0x00000000ffd80a7b, 0x00000000000098af, 0x00000000ffd0a979, 0x00000000fff8a579, 
    0x00000000000059af, 0x00000000000080bf, 0x000000000000904f, 0x00000000ffd00a7b, 
    0x00000000fff0a979, 0x00000000ffe8a579, 0x00000000000059af, 0x00000000ffe0a879, 
    0x00000000ffd8a579, 0x00000000000058af, 0x000000000000894f, 0x00000000ffd0a879, 
    0x000000000000984f, 0x0000000000b60855, 0x0000000000581879, 0x0000004000030815, 
    0x0000000000000118, 0x0000000400000000, 0x0000000000b40005, 0x0000000000601879, 
    0x0000000000083979, 0x0000000000681079, 0x00000000fff80a7b, 0x0000000000103079, 
    0x00000000fff00a7b, 0x0000000000701079, 0x00000000ffe80a7b, 0x0000000000183079, 
    0x00000000ffe00a7b, 0x0000000000781079, 0x00000000ffd80a7b, 0x0000000000203379, 
    0x00000000000098af, 0x00000000fff8a979, 0x00000000fff0a579, 0x00000000000059af, 
    0x000000000000984f, 0x00000000ffe8a979, 0x00000000ffe0a579, 0x00000000000059af, 
    0x00000000000003af, 0x000000000000394f, 0x000000000000984f, 0x0000000000980855, 
    0x0000000000014371, 0x0000000000030355, 0x0000000000000118, 0x0000000800000000, 
    0x0000000000960005, 0x0000000000024371, 0x0000000000030355, 0x0000000000000118, 
    0x0000000400000000, 0x0000000000910005, 0x0000000000284379, 0x0000000000007879, 
    0x0000000000304979, 0x0000000000087079, 0x00000000ffd00a7b, 0x0000000000384079, 
    0x00000000fff80a7b, 0x0000000000107079, 0x00000000fff00a7b, 0x0000000000404079, 
    0x00000000ffe80a7b, 0x0000000000187079, 0x00000000ffe00a7b, 0x00000000000083af, 
    0x00000000ffd0a579, 0x00000000000059af, 0x000000000000934f, 0x00000000fff8a879, 
    0x00000000fff0a579, 0x00000000000058af, 0x00000000ffe8a979, 0x00000000ffe0a579, 
    0x00000000000059af, 0x000000000000984f, 0x000000000000834f, 0x0000000000740355, 
    0x0000000000504379, 0x0000005000030315, 0x0000000000000118, 0x0000000400000000, 
    0x0000000000720005, 0x0000000000584379, 0x0000000000604879, 0x0000000000684979, 
    0x0000000000704079, 0x00000000ffd80a7b, 0x000000000000834f, 0x00000000ffd8a579, 
    0x000000000000594f, 0x000000000000934f, 0x0000000000500355, 0x0000000000296079, 
    0x00000000ffd00a7b, 0x0000000000101879, 0x0000000000181979, 0x0000000000201379, 
    0x0000000000281079, 0x00000000fff80a7b, 0x000000000058847b, 0x000000000060947b, 
    0x000000000068347b, 0x00000000fff8a579, 0x000000000070547b, 0x0000000000096379, 
    0x0000000000116879, 0x0000000000196979, 0x0000000000216079, 0x00000000fff00a7b, 
    0x000000000078347b, 0x000000000080847b, 0x000000000088947b, 0x00000000fff0a579, 
    0x000000000090547b, 0x00000000ffd0a579, 0x000000000098547b, 0x0000000000a0047a, 
    0x00000000000000b7, 0x0000000000000095, 0x0000002100030235, 0x0000000000000118, 
    0x0000000300000000, 0x0000000000490005, 0x0000000000091271, 0x0000000000030255, 
    0x0000000000000118, 0x0000000800000000, 0x0000000000440005, 0x00000000000a1271, 
    0x0000000000030255, 0x0000000000000118, 0x0000000400000000, 0x00000000003f0005, 
    0x0000000000014271, 0x0000000000030255, 0x0000000000000118, 0x0000000800000000, 
    0x00000000003a0005, 0x0000000000301279, 0x0000000000007379, 0x0000000000381879, 
    0x0000000000087979, 0x0000000000401079, 0x00000000ffe80a7b, 0x0000000000107079, 
    0x00000000ffe00a7b, 0x0000000000481079, 0x00000000ffd80a7b, 0x0000000000187779, 
    0x00000000000032af, 0x00000000000098af, 0x000000000000824f, 0x00000000ffe8a379, 
    0x00000000ffe0a579, 0x00000000000053af, 0x00000000000007af, 0x000000000000734f, 
    0x000000000000324f, 0x0000000000220255, 0x0000000000581279, 0x0000004000030215, 
    0x0000000000000118, 0x0000000400000000, 0x0000000000200005, 0x0000000000601279, 
    0x0000000000681379, 0x0000000000701779, 0x0000000000781879, 0x000000000000324f, 
    0x000000000000874f, 0x000000000000724f, 0x0000000000030215, 0x0000000000000018, 
    0x0000000900000000, 0x0000000000000095, 0x0000000000084279, 0x0000000000104379, 
    0x0000000000184779, 0x0000000000204479, 0x000000000060217b, 0x000000000068317b, 
    0x000000000070717b, 0x000000000078417b, 0x0000000000096279, 0x0000000000116379, 
    0x0000000000196479, 0x0000000000216679, 0x000000000080217b, 0x000000000088317b, 
    0x000000000090417b, 0x000000000098617b, 0x00000000000000b7, 0x0000000000000095, 
    0x0000000000000018, 0x0000001200000000, 0x0000000000000095, 0x00000000000010bf, 
    0x0000000000000095, 0x0000000000000018, 0x0000000b00000000, 0x0000000000000095]
  ro := ⟨#[]⟩
  entry := 0

@[simp] theorem musebook_airdrop_entry : musebook_airdrop.entry = 0 := rfl

/-- The decoded instructions. -/
def musebook_airdropIs : Array Insn := #[
    .load 8 2 1 0x0,
    .jmp true 0xa0 2 (.imm 0x3) 481,
    .alu true 0xb0 3 (.reg 1),
    .alu true 0x0 3 (.imm 0x8),
    .load 1 4 1 0x8,
    .jmp true 0x10 4 (.imm 0xff) 9,
    .alu true 0xb0 4 (.reg 1),
    .alu true 0x0 4 (.imm 0x10),
    .ja 14,
    .load 8 4 1 0x58,
    .alu true 0x0 4 (.imm 0x2867),
    .alu true 0x50 4 (.imm 0xfffffffffffffff8),
    .alu true 0x0 3 (.reg 4),
    .alu true 0xb0 4 (.reg 3),
    .load 1 3 4 0x0,
    .jmp true 0x10 3 (.imm 0xff) 19,
    .alu true 0xb0 3 (.reg 4),
    .alu true 0x0 3 (.imm 0x8),
    .ja 23,
    .load 8 3 4 0x50,
    .alu true 0x0 3 (.imm 0x2867),
    .alu true 0x50 3 (.imm 0xfffffffffffffff8),
    .alu true 0x0 3 (.reg 4),
    .load 1 6 3 0x0,
    .jmp true 0x10 6 (.imm 0xff) 28,
    .alu true 0xb0 6 (.reg 3),
    .alu true 0x0 6 (.imm 0x8),
    .ja 32,
    .load 8 6 3 0x50,
    .alu true 0x0 6 (.imm 0x2867),
    .alu true 0x50 6 (.imm 0xfffffffffffffff8),
    .alu true 0x0 6 (.reg 3),
    .alu true 0x0 2 (.imm 0xfffffffffffffffd),
    .jmp true 0x10 2 (.imm 0x0) 46,
    .load 1 7 6 0x0,
    .jmp true 0x10 7 (.imm 0xff) 39,
    .alu true 0xb0 7 (.reg 6),
    .alu true 0x0 7 (.imm 0x8),
    .ja 43,
    .load 8 7 6 0x50,
    .alu true 0x0 7 (.imm 0x2867),
    .alu true 0x50 7 (.imm 0xfffffffffffffff8),
    .alu true 0x0 7 (.reg 6),
    .alu true 0x0 2 (.imm 0xffffffffffffffff),
    .alu true 0xb0 6 (.reg 7),
    .ja 33,
    .load 8 2 6 0x0,
    .load 1 7 1 0x8,
    .jmp true 0x10 7 (.imm 0xff) 52,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 1 7 4 0x0,
    .jmp true 0x10 7 (.imm 0xff) 57,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 1 7 3 0x0,
    .jmp true 0x10 7 (.imm 0xff) 62,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .jmp true 0x30 2 (.imm 0x1) 66,
    .lddw 1 0x300000000,
    .bad,
    .ja 479,
    .alu true 0xb0 7 (.reg 6),
    .alu true 0x0 7 (.imm 0x8),
    .alu true 0x0 7 (.reg 2),
    .load 1 8 6 0x8,
    .jmp true 0x10 8 (.imm 0x0) 402,
    .jmp true 0x10 8 (.imm 0x1) 254,
    .jmp true 0x10 8 (.imm 0x2) 76,
    .lddw 1 0x300000000,
    .bad,
    .ja 479,
    .load 1 8 3 0x1,
    .jmp true 0x10 8 (.imm 0x0) 251,
    .load 1 8 3 0x2,
    .jmp true 0x50 8 (.imm 0x0) 83,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 1 8 1 0xa,
    .jmp true 0x50 8 (.imm 0x0) 88,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 1 8 4 0x2,
    .jmp true 0x50 8 (.imm 0x0) 93,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 8 1 0x30,
    .load 8 9 7 0x0,
    .load 8 0 1 0x38,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xfffffffffffffff8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 9 10 0xffffffffffffffe8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xffffffffffffffd8,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xfffffffffffffff8,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 476,
    .load 8 8 1 0x58,
    .jmp true 0x10 8 (.imm 0x40) 129,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 8 4 0x28,
    .load 8 9 7 0x0,
    .load 8 0 4 0x30,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 4 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 4 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 9 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xffffffffffffffd0,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xfffffffffffffff0,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 476,
    .load 8 8 4 0x50,
    .jmp true 0x10 8 (.imm 0x50) 165,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 8 4 0x58,
    .load 8 9 1 0x10,
    .load 8 0 4 0x60,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 1 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 4 0x68,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 4 0x70,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 1 0x28,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xffffffffffffffe8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 9 10 0xffffffffffffffd8,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xfffffffffffffff8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xffffffffffffffe8,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x10 8 (.imm 0x0) 199,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 8 4 0x78,
    .load 8 9 3 0x8,
    .load 8 0 4 0x80,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 3 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 4 0x88,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 3 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x90,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 3 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 9 10 0xffffffffffffffd0,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xffffffffffffffe0,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 476,
    .load 8 8 4 0xa0,
    .jmp true 0x50 8 (.imm 0x0) 455,
    .load 8 8 4 0x98,
    .load 8 9 1 0x50,
    .jmp true 0x20 8 (.reg 9) 248,
    .load 8 0 3 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0x10 9 (.reg 8),
    .alu true 0x0 8 (.reg 0),
    .jmp true 0xb0 0 (.reg 8) 243,
    .lddw 0 0x1800000000,
    .bad,
    .exit,
    .store 8 1 (.reg 9) 0x50,
    .store 8 3 (.reg 8) 0x48,
    .store 8 4 (.imm 0x1) 0xa0,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .lddw 0 0x600000000,
    .bad,
    .exit,
    .lddw 0 0x800000000,
    .bad,
    .exit,
    .jmp true 0x30 2 (.imm 0x29) 258,
    .lddw 1 0x300000000,
    .bad,
    .ja 479,
    .load 1 8 3 0x1,
    .jmp true 0x50 8 (.imm 0x0) 263,
    .lddw 1 0x800000000,
    .bad,
    .ja 479,
    .load 8 8 1 0x30,
    .load 8 9 7 0x0,
    .load 8 0 1 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xffffffffffffffd0,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 9 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xffffffffffffffd0,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 476,
    .load 8 8 1 0x58,
    .jmp true 0x10 8 (.imm 0x40) 299,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 8 1 0x60,
    .load 8 9 3 0x8,
    .load 8 0 1 0x68,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 3 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 1 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 3 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x78,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 3 3 0x20,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xfffffffffffffff8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0x40 8 (.reg 9),
    .load 8 9 10 0xffffffffffffffe8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xa0 3 (.reg 0),
    .alu true 0x40 9 (.reg 3),
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 476,
    .load 1 3 4 0x1,
    .jmp true 0x50 3 (.imm 0x0) 329,
    .lddw 1 0x800000000,
    .bad,
    .ja 479,
    .load 1 3 4 0x2,
    .jmp true 0x50 3 (.imm 0x0) 334,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 3 4 0x28,
    .load 8 8 7 0x0,
    .load 8 9 4 0x30,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 4 0x38,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .alu true 0xa0 3 (.reg 8),
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0x40 3 (.reg 9),
    .load 8 8 10 0xfffffffffffffff8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 9 10 0xffffffffffffffe8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0x40 8 (.reg 9),
    .alu true 0x40 3 (.reg 8),
    .jmp true 0x50 3 (.imm 0x0) 476,
    .load 8 3 4 0x50,
    .jmp true 0x10 3 (.imm 0x50) 365,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 3 4 0x58,
    .load 8 8 4 0x60,
    .load 8 9 4 0x68,
    .load 8 0 4 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0x40 3 (.reg 8),
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0x40 9 (.reg 5),
    .alu true 0x40 3 (.reg 9),
    .jmp true 0x50 3 (.imm 0x0) 455,
    .load 8 0 6 0x29,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 8 1 0x10,
    .load 8 9 1 0x18,
    .load 8 3 1 0x20,
    .load 8 0 1 0x28,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .store 8 4 (.reg 8) 0x58,
    .store 8 4 (.reg 9) 0x60,
    .store 8 4 (.reg 3) 0x68,
    .load 8 5 10 0xfffffffffffffff8,
    .store 8 4 (.reg 5) 0x70,
    .load 8 3 6 0x9,
    .load 8 8 6 0x11,
    .load 8 9 6 0x19,
    .load 8 0 6 0x21,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .store 8 4 (.reg 3) 0x78,
    .store 8 4 (.reg 8) 0x80,
    .store 8 4 (.reg 9) 0x88,
    .load 8 5 10 0xfffffffffffffff0,
    .store 8 4 (.reg 5) 0x90,
    .load 8 5 10 0xffffffffffffffd0,
    .store 8 4 (.reg 5) 0x98,
    .store 8 4 (.imm 0x0) 0xa0,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .jmp true 0x30 2 (.imm 0x21) 406,
    .lddw 1 0x300000000,
    .bad,
    .ja 479,
    .load 1 2 1 0x9,
    .jmp true 0x50 2 (.imm 0x0) 411,
    .lddw 1 0x800000000,
    .bad,
    .ja 479,
    .load 1 2 1 0xa,
    .jmp true 0x50 2 (.imm 0x0) 416,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 1 2 4 0x1,
    .jmp true 0x50 2 (.imm 0x0) 421,
    .lddw 1 0x800000000,
    .bad,
    .ja 479,
    .load 8 2 1 0x30,
    .load 8 3 7 0x0,
    .load 8 8 1 0x38,
    .load 8 9 7 0x8,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 7 7 0x18,
    .alu true 0xa0 2 (.reg 3),
    .alu true 0xa0 8 (.reg 9),
    .alu true 0x40 2 (.reg 8),
    .load 8 3 10 0xffffffffffffffe8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 3 (.reg 5),
    .alu true 0xa0 7 (.reg 0),
    .alu true 0x40 3 (.reg 7),
    .alu true 0x40 2 (.reg 3),
    .jmp true 0x50 2 (.imm 0x0) 476,
    .load 8 2 1 0x58,
    .jmp true 0x10 2 (.imm 0x40) 447,
    .lddw 1 0x400000000,
    .bad,
    .ja 479,
    .load 8 2 1 0x60,
    .load 8 3 1 0x68,
    .load 8 7 1 0x70,
    .load 8 8 1 0x78,
    .alu true 0x40 2 (.reg 3),
    .alu true 0x40 7 (.reg 8),
    .alu true 0x40 2 (.reg 7),
    .jmp true 0x10 2 (.imm 0x0) 458,
    .lddw 0 0x900000000,
    .bad,
    .exit,
    .load 8 2 4 0x8,
    .load 8 3 4 0x10,
    .load 8 7 4 0x18,
    .load 8 4 4 0x20,
    .store 8 1 (.reg 2) 0x60,
    .store 8 1 (.reg 3) 0x68,
    .store 8 1 (.reg 7) 0x70,
    .store 8 1 (.reg 4) 0x78,
    .load 8 2 6 0x9,
    .load 8 3 6 0x11,
    .load 8 4 6 0x19,
    .load 8 6 6 0x21,
    .store 8 1 (.reg 2) 0x80,
    .store 8 1 (.reg 3) 0x88,
    .store 8 1 (.reg 4) 0x90,
    .store 8 1 (.reg 6) 0x98,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .lddw 0 0x1200000000,
    .bad,
    .exit,
    .alu true 0xb0 0 (.reg 1),
    .exit,
    .lddw 0 0xb00000000,
    .bad,
    .exit]

/-- The words decode to them (checked by evaluation). -/
theorem musebook_airdrop_insns : musebook_airdrop.insns = musebook_airdropIs := by decide +kernel

/-! Each instruction, for `simp` to find by its index. -/
@[simp high] theorem musebook_airdropIs_0 : musebook_airdropIs.getD 0 .bad = .load 8 2 1 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_1 : musebook_airdropIs.getD 1 .bad = .jmp true 0xa0 2 (.imm 0x3) 481 := by decide +kernel
@[simp high] theorem musebook_airdropIs_2 : musebook_airdropIs.getD 2 .bad = .alu true 0xb0 3 (.reg 1) := by decide +kernel
@[simp high] theorem musebook_airdropIs_3 : musebook_airdropIs.getD 3 .bad = .alu true 0x0 3 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_4 : musebook_airdropIs.getD 4 .bad = .load 1 4 1 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_5 : musebook_airdropIs.getD 5 .bad = .jmp true 0x10 4 (.imm 0xff) 9 := by decide +kernel
@[simp high] theorem musebook_airdropIs_6 : musebook_airdropIs.getD 6 .bad = .alu true 0xb0 4 (.reg 1) := by decide +kernel
@[simp high] theorem musebook_airdropIs_7 : musebook_airdropIs.getD 7 .bad = .alu true 0x0 4 (.imm 0x10) := by decide +kernel
@[simp high] theorem musebook_airdropIs_8 : musebook_airdropIs.getD 8 .bad = .ja 14 := by decide +kernel
@[simp high] theorem musebook_airdropIs_9 : musebook_airdropIs.getD 9 .bad = .load 8 4 1 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_10 : musebook_airdropIs.getD 10 .bad = .alu true 0x0 4 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_airdropIs_11 : musebook_airdropIs.getD 11 .bad = .alu true 0x50 4 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_12 : musebook_airdropIs.getD 12 .bad = .alu true 0x0 3 (.reg 4) := by decide +kernel
@[simp high] theorem musebook_airdropIs_13 : musebook_airdropIs.getD 13 .bad = .alu true 0xb0 4 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_14 : musebook_airdropIs.getD 14 .bad = .load 1 3 4 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_15 : musebook_airdropIs.getD 15 .bad = .jmp true 0x10 3 (.imm 0xff) 19 := by decide +kernel
@[simp high] theorem musebook_airdropIs_16 : musebook_airdropIs.getD 16 .bad = .alu true 0xb0 3 (.reg 4) := by decide +kernel
@[simp high] theorem musebook_airdropIs_17 : musebook_airdropIs.getD 17 .bad = .alu true 0x0 3 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_18 : musebook_airdropIs.getD 18 .bad = .ja 23 := by decide +kernel
@[simp high] theorem musebook_airdropIs_19 : musebook_airdropIs.getD 19 .bad = .load 8 3 4 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_20 : musebook_airdropIs.getD 20 .bad = .alu true 0x0 3 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_airdropIs_21 : musebook_airdropIs.getD 21 .bad = .alu true 0x50 3 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_22 : musebook_airdropIs.getD 22 .bad = .alu true 0x0 3 (.reg 4) := by decide +kernel
@[simp high] theorem musebook_airdropIs_23 : musebook_airdropIs.getD 23 .bad = .load 1 6 3 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_24 : musebook_airdropIs.getD 24 .bad = .jmp true 0x10 6 (.imm 0xff) 28 := by decide +kernel
@[simp high] theorem musebook_airdropIs_25 : musebook_airdropIs.getD 25 .bad = .alu true 0xb0 6 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_26 : musebook_airdropIs.getD 26 .bad = .alu true 0x0 6 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_27 : musebook_airdropIs.getD 27 .bad = .ja 32 := by decide +kernel
@[simp high] theorem musebook_airdropIs_28 : musebook_airdropIs.getD 28 .bad = .load 8 6 3 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_29 : musebook_airdropIs.getD 29 .bad = .alu true 0x0 6 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_airdropIs_30 : musebook_airdropIs.getD 30 .bad = .alu true 0x50 6 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_31 : musebook_airdropIs.getD 31 .bad = .alu true 0x0 6 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_32 : musebook_airdropIs.getD 32 .bad = .alu true 0x0 2 (.imm 0xfffffffffffffffd) := by decide +kernel
@[simp high] theorem musebook_airdropIs_33 : musebook_airdropIs.getD 33 .bad = .jmp true 0x10 2 (.imm 0x0) 46 := by decide +kernel
@[simp high] theorem musebook_airdropIs_34 : musebook_airdropIs.getD 34 .bad = .load 1 7 6 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_35 : musebook_airdropIs.getD 35 .bad = .jmp true 0x10 7 (.imm 0xff) 39 := by decide +kernel
@[simp high] theorem musebook_airdropIs_36 : musebook_airdropIs.getD 36 .bad = .alu true 0xb0 7 (.reg 6) := by decide +kernel
@[simp high] theorem musebook_airdropIs_37 : musebook_airdropIs.getD 37 .bad = .alu true 0x0 7 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_38 : musebook_airdropIs.getD 38 .bad = .ja 43 := by decide +kernel
@[simp high] theorem musebook_airdropIs_39 : musebook_airdropIs.getD 39 .bad = .load 8 7 6 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_40 : musebook_airdropIs.getD 40 .bad = .alu true 0x0 7 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_airdropIs_41 : musebook_airdropIs.getD 41 .bad = .alu true 0x50 7 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_42 : musebook_airdropIs.getD 42 .bad = .alu true 0x0 7 (.reg 6) := by decide +kernel
@[simp high] theorem musebook_airdropIs_43 : musebook_airdropIs.getD 43 .bad = .alu true 0x0 2 (.imm 0xffffffffffffffff) := by decide +kernel
@[simp high] theorem musebook_airdropIs_44 : musebook_airdropIs.getD 44 .bad = .alu true 0xb0 6 (.reg 7) := by decide +kernel
@[simp high] theorem musebook_airdropIs_45 : musebook_airdropIs.getD 45 .bad = .ja 33 := by decide +kernel
@[simp high] theorem musebook_airdropIs_46 : musebook_airdropIs.getD 46 .bad = .load 8 2 6 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_47 : musebook_airdropIs.getD 47 .bad = .load 1 7 1 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_48 : musebook_airdropIs.getD 48 .bad = .jmp true 0x10 7 (.imm 0xff) 52 := by decide +kernel
@[simp high] theorem musebook_airdropIs_49 : musebook_airdropIs.getD 49 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_50 : musebook_airdropIs.getD 50 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_51 : musebook_airdropIs.getD 51 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_52 : musebook_airdropIs.getD 52 .bad = .load 1 7 4 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_53 : musebook_airdropIs.getD 53 .bad = .jmp true 0x10 7 (.imm 0xff) 57 := by decide +kernel
@[simp high] theorem musebook_airdropIs_54 : musebook_airdropIs.getD 54 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_55 : musebook_airdropIs.getD 55 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_56 : musebook_airdropIs.getD 56 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_57 : musebook_airdropIs.getD 57 .bad = .load 1 7 3 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_58 : musebook_airdropIs.getD 58 .bad = .jmp true 0x10 7 (.imm 0xff) 62 := by decide +kernel
@[simp high] theorem musebook_airdropIs_59 : musebook_airdropIs.getD 59 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_60 : musebook_airdropIs.getD 60 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_61 : musebook_airdropIs.getD 61 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_62 : musebook_airdropIs.getD 62 .bad = .jmp true 0x30 2 (.imm 0x1) 66 := by decide +kernel
@[simp high] theorem musebook_airdropIs_63 : musebook_airdropIs.getD 63 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_64 : musebook_airdropIs.getD 64 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_65 : musebook_airdropIs.getD 65 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_66 : musebook_airdropIs.getD 66 .bad = .alu true 0xb0 7 (.reg 6) := by decide +kernel
@[simp high] theorem musebook_airdropIs_67 : musebook_airdropIs.getD 67 .bad = .alu true 0x0 7 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_68 : musebook_airdropIs.getD 68 .bad = .alu true 0x0 7 (.reg 2) := by decide +kernel
@[simp high] theorem musebook_airdropIs_69 : musebook_airdropIs.getD 69 .bad = .load 1 8 6 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_70 : musebook_airdropIs.getD 70 .bad = .jmp true 0x10 8 (.imm 0x0) 402 := by decide +kernel
@[simp high] theorem musebook_airdropIs_71 : musebook_airdropIs.getD 71 .bad = .jmp true 0x10 8 (.imm 0x1) 254 := by decide +kernel
@[simp high] theorem musebook_airdropIs_72 : musebook_airdropIs.getD 72 .bad = .jmp true 0x10 8 (.imm 0x2) 76 := by decide +kernel
@[simp high] theorem musebook_airdropIs_73 : musebook_airdropIs.getD 73 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_74 : musebook_airdropIs.getD 74 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_75 : musebook_airdropIs.getD 75 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_76 : musebook_airdropIs.getD 76 .bad = .load 1 8 3 0x1 := by decide +kernel
@[simp high] theorem musebook_airdropIs_77 : musebook_airdropIs.getD 77 .bad = .jmp true 0x10 8 (.imm 0x0) 251 := by decide +kernel
@[simp high] theorem musebook_airdropIs_78 : musebook_airdropIs.getD 78 .bad = .load 1 8 3 0x2 := by decide +kernel
@[simp high] theorem musebook_airdropIs_79 : musebook_airdropIs.getD 79 .bad = .jmp true 0x50 8 (.imm 0x0) 83 := by decide +kernel
@[simp high] theorem musebook_airdropIs_80 : musebook_airdropIs.getD 80 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_81 : musebook_airdropIs.getD 81 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_82 : musebook_airdropIs.getD 82 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_83 : musebook_airdropIs.getD 83 .bad = .load 1 8 1 0xa := by decide +kernel
@[simp high] theorem musebook_airdropIs_84 : musebook_airdropIs.getD 84 .bad = .jmp true 0x50 8 (.imm 0x0) 88 := by decide +kernel
@[simp high] theorem musebook_airdropIs_85 : musebook_airdropIs.getD 85 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_86 : musebook_airdropIs.getD 86 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_87 : musebook_airdropIs.getD 87 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_88 : musebook_airdropIs.getD 88 .bad = .load 1 8 4 0x2 := by decide +kernel
@[simp high] theorem musebook_airdropIs_89 : musebook_airdropIs.getD 89 .bad = .jmp true 0x50 8 (.imm 0x0) 93 := by decide +kernel
@[simp high] theorem musebook_airdropIs_90 : musebook_airdropIs.getD 90 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_91 : musebook_airdropIs.getD 91 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_92 : musebook_airdropIs.getD 92 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_93 : musebook_airdropIs.getD 93 .bad = .load 8 8 1 0x30 := by decide +kernel
@[simp high] theorem musebook_airdropIs_94 : musebook_airdropIs.getD 94 .bad = .load 8 9 7 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_95 : musebook_airdropIs.getD 95 .bad = .load 8 0 1 0x38 := by decide +kernel
@[simp high] theorem musebook_airdropIs_96 : musebook_airdropIs.getD 96 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_97 : musebook_airdropIs.getD 97 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_98 : musebook_airdropIs.getD 98 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_99 : musebook_airdropIs.getD 99 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_airdropIs_100 : musebook_airdropIs.getD 100 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_101 : musebook_airdropIs.getD 101 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_102 : musebook_airdropIs.getD 102 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_103 : musebook_airdropIs.getD 103 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_airdropIs_104 : musebook_airdropIs.getD 104 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_105 : musebook_airdropIs.getD 105 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_106 : musebook_airdropIs.getD 106 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_107 : musebook_airdropIs.getD 107 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_108 : musebook_airdropIs.getD 108 .bad = .load 8 9 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_109 : musebook_airdropIs.getD 109 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_110 : musebook_airdropIs.getD 110 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_111 : musebook_airdropIs.getD 111 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_112 : musebook_airdropIs.getD 112 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_113 : musebook_airdropIs.getD 113 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_114 : musebook_airdropIs.getD 114 .bad = .load 8 9 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_115 : musebook_airdropIs.getD 115 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_116 : musebook_airdropIs.getD 116 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_117 : musebook_airdropIs.getD 117 .bad = .load 8 8 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_118 : musebook_airdropIs.getD 118 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_119 : musebook_airdropIs.getD 119 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_120 : musebook_airdropIs.getD 120 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_121 : musebook_airdropIs.getD 121 .bad = .load 8 8 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_122 : musebook_airdropIs.getD 122 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_123 : musebook_airdropIs.getD 123 .bad = .jmp true 0x50 8 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_124 : musebook_airdropIs.getD 124 .bad = .load 8 8 1 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_125 : musebook_airdropIs.getD 125 .bad = .jmp true 0x10 8 (.imm 0x40) 129 := by decide +kernel
@[simp high] theorem musebook_airdropIs_126 : musebook_airdropIs.getD 126 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_127 : musebook_airdropIs.getD 127 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_128 : musebook_airdropIs.getD 128 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_129 : musebook_airdropIs.getD 129 .bad = .load 8 8 4 0x28 := by decide +kernel
@[simp high] theorem musebook_airdropIs_130 : musebook_airdropIs.getD 130 .bad = .load 8 9 7 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_131 : musebook_airdropIs.getD 131 .bad = .load 8 0 4 0x30 := by decide +kernel
@[simp high] theorem musebook_airdropIs_132 : musebook_airdropIs.getD 132 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_133 : musebook_airdropIs.getD 133 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_134 : musebook_airdropIs.getD 134 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_135 : musebook_airdropIs.getD 135 .bad = .load 8 0 4 0x38 := by decide +kernel
@[simp high] theorem musebook_airdropIs_136 : musebook_airdropIs.getD 136 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_137 : musebook_airdropIs.getD 137 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_138 : musebook_airdropIs.getD 138 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_139 : musebook_airdropIs.getD 139 .bad = .load 8 0 4 0x40 := by decide +kernel
@[simp high] theorem musebook_airdropIs_140 : musebook_airdropIs.getD 140 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_141 : musebook_airdropIs.getD 141 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_142 : musebook_airdropIs.getD 142 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_143 : musebook_airdropIs.getD 143 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_144 : musebook_airdropIs.getD 144 .bad = .load 8 9 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_145 : musebook_airdropIs.getD 145 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_146 : musebook_airdropIs.getD 146 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_147 : musebook_airdropIs.getD 147 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_148 : musebook_airdropIs.getD 148 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_149 : musebook_airdropIs.getD 149 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_150 : musebook_airdropIs.getD 150 .bad = .load 8 9 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_151 : musebook_airdropIs.getD 151 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_152 : musebook_airdropIs.getD 152 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_153 : musebook_airdropIs.getD 153 .bad = .load 8 8 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_154 : musebook_airdropIs.getD 154 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_155 : musebook_airdropIs.getD 155 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_156 : musebook_airdropIs.getD 156 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_157 : musebook_airdropIs.getD 157 .bad = .load 8 8 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_158 : musebook_airdropIs.getD 158 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_159 : musebook_airdropIs.getD 159 .bad = .jmp true 0x50 8 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_160 : musebook_airdropIs.getD 160 .bad = .load 8 8 4 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_161 : musebook_airdropIs.getD 161 .bad = .jmp true 0x10 8 (.imm 0x50) 165 := by decide +kernel
@[simp high] theorem musebook_airdropIs_162 : musebook_airdropIs.getD 162 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_163 : musebook_airdropIs.getD 163 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_164 : musebook_airdropIs.getD 164 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_165 : musebook_airdropIs.getD 165 .bad = .load 8 8 4 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_166 : musebook_airdropIs.getD 166 .bad = .load 8 9 1 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_167 : musebook_airdropIs.getD 167 .bad = .load 8 0 4 0x60 := by decide +kernel
@[simp high] theorem musebook_airdropIs_168 : musebook_airdropIs.getD 168 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_169 : musebook_airdropIs.getD 169 .bad = .load 8 0 1 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_170 : musebook_airdropIs.getD 170 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_171 : musebook_airdropIs.getD 171 .bad = .load 8 0 4 0x68 := by decide +kernel
@[simp high] theorem musebook_airdropIs_172 : musebook_airdropIs.getD 172 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_173 : musebook_airdropIs.getD 173 .bad = .load 8 0 1 0x20 := by decide +kernel
@[simp high] theorem musebook_airdropIs_174 : musebook_airdropIs.getD 174 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_175 : musebook_airdropIs.getD 175 .bad = .load 8 0 4 0x70 := by decide +kernel
@[simp high] theorem musebook_airdropIs_176 : musebook_airdropIs.getD 176 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_177 : musebook_airdropIs.getD 177 .bad = .load 8 0 1 0x28 := by decide +kernel
@[simp high] theorem musebook_airdropIs_178 : musebook_airdropIs.getD 178 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_179 : musebook_airdropIs.getD 179 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_180 : musebook_airdropIs.getD 180 .bad = .load 8 9 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_181 : musebook_airdropIs.getD 181 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_182 : musebook_airdropIs.getD 182 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_183 : musebook_airdropIs.getD 183 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_184 : musebook_airdropIs.getD 184 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_185 : musebook_airdropIs.getD 185 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_186 : musebook_airdropIs.getD 186 .bad = .load 8 9 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_187 : musebook_airdropIs.getD 187 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_188 : musebook_airdropIs.getD 188 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_189 : musebook_airdropIs.getD 189 .bad = .load 8 8 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_190 : musebook_airdropIs.getD 190 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_191 : musebook_airdropIs.getD 191 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_192 : musebook_airdropIs.getD 192 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_193 : musebook_airdropIs.getD 193 .bad = .load 8 8 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_194 : musebook_airdropIs.getD 194 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_195 : musebook_airdropIs.getD 195 .bad = .jmp true 0x10 8 (.imm 0x0) 199 := by decide +kernel
@[simp high] theorem musebook_airdropIs_196 : musebook_airdropIs.getD 196 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_197 : musebook_airdropIs.getD 197 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_198 : musebook_airdropIs.getD 198 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_199 : musebook_airdropIs.getD 199 .bad = .load 8 8 4 0x78 := by decide +kernel
@[simp high] theorem musebook_airdropIs_200 : musebook_airdropIs.getD 200 .bad = .load 8 9 3 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_201 : musebook_airdropIs.getD 201 .bad = .load 8 0 4 0x80 := by decide +kernel
@[simp high] theorem musebook_airdropIs_202 : musebook_airdropIs.getD 202 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_203 : musebook_airdropIs.getD 203 .bad = .load 8 0 3 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_204 : musebook_airdropIs.getD 204 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_205 : musebook_airdropIs.getD 205 .bad = .load 8 0 4 0x88 := by decide +kernel
@[simp high] theorem musebook_airdropIs_206 : musebook_airdropIs.getD 206 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_207 : musebook_airdropIs.getD 207 .bad = .load 8 0 3 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_208 : musebook_airdropIs.getD 208 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_209 : musebook_airdropIs.getD 209 .bad = .load 8 0 4 0x90 := by decide +kernel
@[simp high] theorem musebook_airdropIs_210 : musebook_airdropIs.getD 210 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_211 : musebook_airdropIs.getD 211 .bad = .load 8 0 3 0x20 := by decide +kernel
@[simp high] theorem musebook_airdropIs_212 : musebook_airdropIs.getD 212 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_213 : musebook_airdropIs.getD 213 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_214 : musebook_airdropIs.getD 214 .bad = .load 8 9 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_215 : musebook_airdropIs.getD 215 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_216 : musebook_airdropIs.getD 216 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_217 : musebook_airdropIs.getD 217 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_218 : musebook_airdropIs.getD 218 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_219 : musebook_airdropIs.getD 219 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_220 : musebook_airdropIs.getD 220 .bad = .load 8 9 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_221 : musebook_airdropIs.getD 221 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_222 : musebook_airdropIs.getD 222 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_223 : musebook_airdropIs.getD 223 .bad = .load 8 8 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_224 : musebook_airdropIs.getD 224 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_225 : musebook_airdropIs.getD 225 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_226 : musebook_airdropIs.getD 226 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_227 : musebook_airdropIs.getD 227 .bad = .load 8 8 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_228 : musebook_airdropIs.getD 228 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_229 : musebook_airdropIs.getD 229 .bad = .jmp true 0x50 8 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_230 : musebook_airdropIs.getD 230 .bad = .load 8 8 4 0xa0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_231 : musebook_airdropIs.getD 231 .bad = .jmp true 0x50 8 (.imm 0x0) 455 := by decide +kernel
@[simp high] theorem musebook_airdropIs_232 : musebook_airdropIs.getD 232 .bad = .load 8 8 4 0x98 := by decide +kernel
@[simp high] theorem musebook_airdropIs_233 : musebook_airdropIs.getD 233 .bad = .load 8 9 1 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_234 : musebook_airdropIs.getD 234 .bad = .jmp true 0x20 8 (.reg 9) 248 := by decide +kernel
@[simp high] theorem musebook_airdropIs_235 : musebook_airdropIs.getD 235 .bad = .load 8 0 3 0x48 := by decide +kernel
@[simp high] theorem musebook_airdropIs_236 : musebook_airdropIs.getD 236 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_237 : musebook_airdropIs.getD 237 .bad = .alu true 0x10 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_238 : musebook_airdropIs.getD 238 .bad = .alu true 0x0 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_airdropIs_239 : musebook_airdropIs.getD 239 .bad = .jmp true 0xb0 0 (.reg 8) 243 := by decide +kernel
@[simp high] theorem musebook_airdropIs_240 : musebook_airdropIs.getD 240 .bad = .lddw 0 0x1800000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_241 : musebook_airdropIs.getD 241 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_242 : musebook_airdropIs.getD 242 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_243 : musebook_airdropIs.getD 243 .bad = .store 8 1 (.reg 9) 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_244 : musebook_airdropIs.getD 244 .bad = .store 8 3 (.reg 8) 0x48 := by decide +kernel
@[simp high] theorem musebook_airdropIs_245 : musebook_airdropIs.getD 245 .bad = .store 8 4 (.imm 0x1) 0xa0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_246 : musebook_airdropIs.getD 246 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_airdropIs_247 : musebook_airdropIs.getD 247 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_248 : musebook_airdropIs.getD 248 .bad = .lddw 0 0x600000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_249 : musebook_airdropIs.getD 249 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_250 : musebook_airdropIs.getD 250 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_251 : musebook_airdropIs.getD 251 .bad = .lddw 0 0x800000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_252 : musebook_airdropIs.getD 252 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_253 : musebook_airdropIs.getD 253 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_254 : musebook_airdropIs.getD 254 .bad = .jmp true 0x30 2 (.imm 0x29) 258 := by decide +kernel
@[simp high] theorem musebook_airdropIs_255 : musebook_airdropIs.getD 255 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_256 : musebook_airdropIs.getD 256 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_257 : musebook_airdropIs.getD 257 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_258 : musebook_airdropIs.getD 258 .bad = .load 1 8 3 0x1 := by decide +kernel
@[simp high] theorem musebook_airdropIs_259 : musebook_airdropIs.getD 259 .bad = .jmp true 0x50 8 (.imm 0x0) 263 := by decide +kernel
@[simp high] theorem musebook_airdropIs_260 : musebook_airdropIs.getD 260 .bad = .lddw 1 0x800000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_261 : musebook_airdropIs.getD 261 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_262 : musebook_airdropIs.getD 262 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_263 : musebook_airdropIs.getD 263 .bad = .load 8 8 1 0x30 := by decide +kernel
@[simp high] theorem musebook_airdropIs_264 : musebook_airdropIs.getD 264 .bad = .load 8 9 7 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_265 : musebook_airdropIs.getD 265 .bad = .load 8 0 1 0x38 := by decide +kernel
@[simp high] theorem musebook_airdropIs_266 : musebook_airdropIs.getD 266 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_267 : musebook_airdropIs.getD 267 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_268 : musebook_airdropIs.getD 268 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_269 : musebook_airdropIs.getD 269 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_airdropIs_270 : musebook_airdropIs.getD 270 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_271 : musebook_airdropIs.getD 271 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_272 : musebook_airdropIs.getD 272 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_273 : musebook_airdropIs.getD 273 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_airdropIs_274 : musebook_airdropIs.getD 274 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_275 : musebook_airdropIs.getD 275 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_276 : musebook_airdropIs.getD 276 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_277 : musebook_airdropIs.getD 277 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_278 : musebook_airdropIs.getD 278 .bad = .load 8 9 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_279 : musebook_airdropIs.getD 279 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_280 : musebook_airdropIs.getD 280 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_281 : musebook_airdropIs.getD 281 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_282 : musebook_airdropIs.getD 282 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_283 : musebook_airdropIs.getD 283 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_284 : musebook_airdropIs.getD 284 .bad = .load 8 9 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_285 : musebook_airdropIs.getD 285 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_286 : musebook_airdropIs.getD 286 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_287 : musebook_airdropIs.getD 287 .bad = .load 8 8 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_288 : musebook_airdropIs.getD 288 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_289 : musebook_airdropIs.getD 289 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_290 : musebook_airdropIs.getD 290 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_291 : musebook_airdropIs.getD 291 .bad = .load 8 8 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_292 : musebook_airdropIs.getD 292 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_293 : musebook_airdropIs.getD 293 .bad = .jmp true 0x50 8 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_294 : musebook_airdropIs.getD 294 .bad = .load 8 8 1 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_295 : musebook_airdropIs.getD 295 .bad = .jmp true 0x10 8 (.imm 0x40) 299 := by decide +kernel
@[simp high] theorem musebook_airdropIs_296 : musebook_airdropIs.getD 296 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_297 : musebook_airdropIs.getD 297 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_298 : musebook_airdropIs.getD 298 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_299 : musebook_airdropIs.getD 299 .bad = .load 8 8 1 0x60 := by decide +kernel
@[simp high] theorem musebook_airdropIs_300 : musebook_airdropIs.getD 300 .bad = .load 8 9 3 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_301 : musebook_airdropIs.getD 301 .bad = .load 8 0 1 0x68 := by decide +kernel
@[simp high] theorem musebook_airdropIs_302 : musebook_airdropIs.getD 302 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_303 : musebook_airdropIs.getD 303 .bad = .load 8 0 3 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_304 : musebook_airdropIs.getD 304 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_305 : musebook_airdropIs.getD 305 .bad = .load 8 0 1 0x70 := by decide +kernel
@[simp high] theorem musebook_airdropIs_306 : musebook_airdropIs.getD 306 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_307 : musebook_airdropIs.getD 307 .bad = .load 8 0 3 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_308 : musebook_airdropIs.getD 308 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_309 : musebook_airdropIs.getD 309 .bad = .load 8 0 1 0x78 := by decide +kernel
@[simp high] theorem musebook_airdropIs_310 : musebook_airdropIs.getD 310 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_311 : musebook_airdropIs.getD 311 .bad = .load 8 3 3 0x20 := by decide +kernel
@[simp high] theorem musebook_airdropIs_312 : musebook_airdropIs.getD 312 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_313 : musebook_airdropIs.getD 313 .bad = .load 8 9 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_314 : musebook_airdropIs.getD 314 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_315 : musebook_airdropIs.getD 315 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_316 : musebook_airdropIs.getD 316 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_317 : musebook_airdropIs.getD 317 .bad = .load 8 9 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_318 : musebook_airdropIs.getD 318 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_319 : musebook_airdropIs.getD 319 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_320 : musebook_airdropIs.getD 320 .bad = .alu true 0xa0 3 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_airdropIs_321 : musebook_airdropIs.getD 321 .bad = .alu true 0x40 9 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_322 : musebook_airdropIs.getD 322 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_323 : musebook_airdropIs.getD 323 .bad = .jmp true 0x50 8 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_324 : musebook_airdropIs.getD 324 .bad = .load 1 3 4 0x1 := by decide +kernel
@[simp high] theorem musebook_airdropIs_325 : musebook_airdropIs.getD 325 .bad = .jmp true 0x50 3 (.imm 0x0) 329 := by decide +kernel
@[simp high] theorem musebook_airdropIs_326 : musebook_airdropIs.getD 326 .bad = .lddw 1 0x800000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_327 : musebook_airdropIs.getD 327 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_328 : musebook_airdropIs.getD 328 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_329 : musebook_airdropIs.getD 329 .bad = .load 1 3 4 0x2 := by decide +kernel
@[simp high] theorem musebook_airdropIs_330 : musebook_airdropIs.getD 330 .bad = .jmp true 0x50 3 (.imm 0x0) 334 := by decide +kernel
@[simp high] theorem musebook_airdropIs_331 : musebook_airdropIs.getD 331 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_332 : musebook_airdropIs.getD 332 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_333 : musebook_airdropIs.getD 333 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_334 : musebook_airdropIs.getD 334 .bad = .load 8 3 4 0x28 := by decide +kernel
@[simp high] theorem musebook_airdropIs_335 : musebook_airdropIs.getD 335 .bad = .load 8 8 7 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_336 : musebook_airdropIs.getD 336 .bad = .load 8 9 4 0x30 := by decide +kernel
@[simp high] theorem musebook_airdropIs_337 : musebook_airdropIs.getD 337 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_338 : musebook_airdropIs.getD 338 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_339 : musebook_airdropIs.getD 339 .bad = .load 8 0 4 0x38 := by decide +kernel
@[simp high] theorem musebook_airdropIs_340 : musebook_airdropIs.getD 340 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_341 : musebook_airdropIs.getD 341 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_342 : musebook_airdropIs.getD 342 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_343 : musebook_airdropIs.getD 343 .bad = .load 8 0 4 0x40 := by decide +kernel
@[simp high] theorem musebook_airdropIs_344 : musebook_airdropIs.getD 344 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_345 : musebook_airdropIs.getD 345 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_346 : musebook_airdropIs.getD 346 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_347 : musebook_airdropIs.getD 347 .bad = .alu true 0xa0 3 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_348 : musebook_airdropIs.getD 348 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_349 : musebook_airdropIs.getD 349 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_350 : musebook_airdropIs.getD 350 .bad = .alu true 0x40 3 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_351 : musebook_airdropIs.getD 351 .bad = .load 8 8 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_352 : musebook_airdropIs.getD 352 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_353 : musebook_airdropIs.getD 353 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_354 : musebook_airdropIs.getD 354 .bad = .load 8 9 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_355 : musebook_airdropIs.getD 355 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_356 : musebook_airdropIs.getD 356 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_357 : musebook_airdropIs.getD 357 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_358 : musebook_airdropIs.getD 358 .bad = .alu true 0x40 3 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_359 : musebook_airdropIs.getD 359 .bad = .jmp true 0x50 3 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_360 : musebook_airdropIs.getD 360 .bad = .load 8 3 4 0x50 := by decide +kernel
@[simp high] theorem musebook_airdropIs_361 : musebook_airdropIs.getD 361 .bad = .jmp true 0x10 3 (.imm 0x50) 365 := by decide +kernel
@[simp high] theorem musebook_airdropIs_362 : musebook_airdropIs.getD 362 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_363 : musebook_airdropIs.getD 363 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_364 : musebook_airdropIs.getD 364 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_365 : musebook_airdropIs.getD 365 .bad = .load 8 3 4 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_366 : musebook_airdropIs.getD 366 .bad = .load 8 8 4 0x60 := by decide +kernel
@[simp high] theorem musebook_airdropIs_367 : musebook_airdropIs.getD 367 .bad = .load 8 9 4 0x68 := by decide +kernel
@[simp high] theorem musebook_airdropIs_368 : musebook_airdropIs.getD 368 .bad = .load 8 0 4 0x70 := by decide +kernel
@[simp high] theorem musebook_airdropIs_369 : musebook_airdropIs.getD 369 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_370 : musebook_airdropIs.getD 370 .bad = .alu true 0x40 3 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_371 : musebook_airdropIs.getD 371 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_372 : musebook_airdropIs.getD 372 .bad = .alu true 0x40 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_373 : musebook_airdropIs.getD 373 .bad = .alu true 0x40 3 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_374 : musebook_airdropIs.getD 374 .bad = .jmp true 0x50 3 (.imm 0x0) 455 := by decide +kernel
@[simp high] theorem musebook_airdropIs_375 : musebook_airdropIs.getD 375 .bad = .load 8 0 6 0x29 := by decide +kernel
@[simp high] theorem musebook_airdropIs_376 : musebook_airdropIs.getD 376 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_377 : musebook_airdropIs.getD 377 .bad = .load 8 8 1 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_378 : musebook_airdropIs.getD 378 .bad = .load 8 9 1 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_379 : musebook_airdropIs.getD 379 .bad = .load 8 3 1 0x20 := by decide +kernel
@[simp high] theorem musebook_airdropIs_380 : musebook_airdropIs.getD 380 .bad = .load 8 0 1 0x28 := by decide +kernel
@[simp high] theorem musebook_airdropIs_381 : musebook_airdropIs.getD 381 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_382 : musebook_airdropIs.getD 382 .bad = .store 8 4 (.reg 8) 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_383 : musebook_airdropIs.getD 383 .bad = .store 8 4 (.reg 9) 0x60 := by decide +kernel
@[simp high] theorem musebook_airdropIs_384 : musebook_airdropIs.getD 384 .bad = .store 8 4 (.reg 3) 0x68 := by decide +kernel
@[simp high] theorem musebook_airdropIs_385 : musebook_airdropIs.getD 385 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_386 : musebook_airdropIs.getD 386 .bad = .store 8 4 (.reg 5) 0x70 := by decide +kernel
@[simp high] theorem musebook_airdropIs_387 : musebook_airdropIs.getD 387 .bad = .load 8 3 6 0x9 := by decide +kernel
@[simp high] theorem musebook_airdropIs_388 : musebook_airdropIs.getD 388 .bad = .load 8 8 6 0x11 := by decide +kernel
@[simp high] theorem musebook_airdropIs_389 : musebook_airdropIs.getD 389 .bad = .load 8 9 6 0x19 := by decide +kernel
@[simp high] theorem musebook_airdropIs_390 : musebook_airdropIs.getD 390 .bad = .load 8 0 6 0x21 := by decide +kernel
@[simp high] theorem musebook_airdropIs_391 : musebook_airdropIs.getD 391 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_392 : musebook_airdropIs.getD 392 .bad = .store 8 4 (.reg 3) 0x78 := by decide +kernel
@[simp high] theorem musebook_airdropIs_393 : musebook_airdropIs.getD 393 .bad = .store 8 4 (.reg 8) 0x80 := by decide +kernel
@[simp high] theorem musebook_airdropIs_394 : musebook_airdropIs.getD 394 .bad = .store 8 4 (.reg 9) 0x88 := by decide +kernel
@[simp high] theorem musebook_airdropIs_395 : musebook_airdropIs.getD 395 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_396 : musebook_airdropIs.getD 396 .bad = .store 8 4 (.reg 5) 0x90 := by decide +kernel
@[simp high] theorem musebook_airdropIs_397 : musebook_airdropIs.getD 397 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_398 : musebook_airdropIs.getD 398 .bad = .store 8 4 (.reg 5) 0x98 := by decide +kernel
@[simp high] theorem musebook_airdropIs_399 : musebook_airdropIs.getD 399 .bad = .store 8 4 (.imm 0x0) 0xa0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_400 : musebook_airdropIs.getD 400 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_airdropIs_401 : musebook_airdropIs.getD 401 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_402 : musebook_airdropIs.getD 402 .bad = .jmp true 0x30 2 (.imm 0x21) 406 := by decide +kernel
@[simp high] theorem musebook_airdropIs_403 : musebook_airdropIs.getD 403 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_404 : musebook_airdropIs.getD 404 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_405 : musebook_airdropIs.getD 405 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_406 : musebook_airdropIs.getD 406 .bad = .load 1 2 1 0x9 := by decide +kernel
@[simp high] theorem musebook_airdropIs_407 : musebook_airdropIs.getD 407 .bad = .jmp true 0x50 2 (.imm 0x0) 411 := by decide +kernel
@[simp high] theorem musebook_airdropIs_408 : musebook_airdropIs.getD 408 .bad = .lddw 1 0x800000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_409 : musebook_airdropIs.getD 409 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_410 : musebook_airdropIs.getD 410 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_411 : musebook_airdropIs.getD 411 .bad = .load 1 2 1 0xa := by decide +kernel
@[simp high] theorem musebook_airdropIs_412 : musebook_airdropIs.getD 412 .bad = .jmp true 0x50 2 (.imm 0x0) 416 := by decide +kernel
@[simp high] theorem musebook_airdropIs_413 : musebook_airdropIs.getD 413 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_414 : musebook_airdropIs.getD 414 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_415 : musebook_airdropIs.getD 415 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_416 : musebook_airdropIs.getD 416 .bad = .load 1 2 4 0x1 := by decide +kernel
@[simp high] theorem musebook_airdropIs_417 : musebook_airdropIs.getD 417 .bad = .jmp true 0x50 2 (.imm 0x0) 421 := by decide +kernel
@[simp high] theorem musebook_airdropIs_418 : musebook_airdropIs.getD 418 .bad = .lddw 1 0x800000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_419 : musebook_airdropIs.getD 419 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_420 : musebook_airdropIs.getD 420 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_421 : musebook_airdropIs.getD 421 .bad = .load 8 2 1 0x30 := by decide +kernel
@[simp high] theorem musebook_airdropIs_422 : musebook_airdropIs.getD 422 .bad = .load 8 3 7 0x0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_423 : musebook_airdropIs.getD 423 .bad = .load 8 8 1 0x38 := by decide +kernel
@[simp high] theorem musebook_airdropIs_424 : musebook_airdropIs.getD 424 .bad = .load 8 9 7 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_425 : musebook_airdropIs.getD 425 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_airdropIs_426 : musebook_airdropIs.getD 426 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_427 : musebook_airdropIs.getD 427 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_428 : musebook_airdropIs.getD 428 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_429 : musebook_airdropIs.getD 429 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_airdropIs_430 : musebook_airdropIs.getD 430 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_431 : musebook_airdropIs.getD 431 .bad = .load 8 7 7 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_432 : musebook_airdropIs.getD 432 .bad = .alu true 0xa0 2 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_433 : musebook_airdropIs.getD 433 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_airdropIs_434 : musebook_airdropIs.getD 434 .bad = .alu true 0x40 2 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_435 : musebook_airdropIs.getD 435 .bad = .load 8 3 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_436 : musebook_airdropIs.getD 436 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_airdropIs_437 : musebook_airdropIs.getD 437 .bad = .alu true 0xa0 3 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_airdropIs_438 : musebook_airdropIs.getD 438 .bad = .alu true 0xa0 7 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_airdropIs_439 : musebook_airdropIs.getD 439 .bad = .alu true 0x40 3 (.reg 7) := by decide +kernel
@[simp high] theorem musebook_airdropIs_440 : musebook_airdropIs.getD 440 .bad = .alu true 0x40 2 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_441 : musebook_airdropIs.getD 441 .bad = .jmp true 0x50 2 (.imm 0x0) 476 := by decide +kernel
@[simp high] theorem musebook_airdropIs_442 : musebook_airdropIs.getD 442 .bad = .load 8 2 1 0x58 := by decide +kernel
@[simp high] theorem musebook_airdropIs_443 : musebook_airdropIs.getD 443 .bad = .jmp true 0x10 2 (.imm 0x40) 447 := by decide +kernel
@[simp high] theorem musebook_airdropIs_444 : musebook_airdropIs.getD 444 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_445 : musebook_airdropIs.getD 445 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_446 : musebook_airdropIs.getD 446 .bad = .ja 479 := by decide +kernel
@[simp high] theorem musebook_airdropIs_447 : musebook_airdropIs.getD 447 .bad = .load 8 2 1 0x60 := by decide +kernel
@[simp high] theorem musebook_airdropIs_448 : musebook_airdropIs.getD 448 .bad = .load 8 3 1 0x68 := by decide +kernel
@[simp high] theorem musebook_airdropIs_449 : musebook_airdropIs.getD 449 .bad = .load 8 7 1 0x70 := by decide +kernel
@[simp high] theorem musebook_airdropIs_450 : musebook_airdropIs.getD 450 .bad = .load 8 8 1 0x78 := by decide +kernel
@[simp high] theorem musebook_airdropIs_451 : musebook_airdropIs.getD 451 .bad = .alu true 0x40 2 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_airdropIs_452 : musebook_airdropIs.getD 452 .bad = .alu true 0x40 7 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_airdropIs_453 : musebook_airdropIs.getD 453 .bad = .alu true 0x40 2 (.reg 7) := by decide +kernel
@[simp high] theorem musebook_airdropIs_454 : musebook_airdropIs.getD 454 .bad = .jmp true 0x10 2 (.imm 0x0) 458 := by decide +kernel
@[simp high] theorem musebook_airdropIs_455 : musebook_airdropIs.getD 455 .bad = .lddw 0 0x900000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_456 : musebook_airdropIs.getD 456 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_457 : musebook_airdropIs.getD 457 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_458 : musebook_airdropIs.getD 458 .bad = .load 8 2 4 0x8 := by decide +kernel
@[simp high] theorem musebook_airdropIs_459 : musebook_airdropIs.getD 459 .bad = .load 8 3 4 0x10 := by decide +kernel
@[simp high] theorem musebook_airdropIs_460 : musebook_airdropIs.getD 460 .bad = .load 8 7 4 0x18 := by decide +kernel
@[simp high] theorem musebook_airdropIs_461 : musebook_airdropIs.getD 461 .bad = .load 8 4 4 0x20 := by decide +kernel
@[simp high] theorem musebook_airdropIs_462 : musebook_airdropIs.getD 462 .bad = .store 8 1 (.reg 2) 0x60 := by decide +kernel
@[simp high] theorem musebook_airdropIs_463 : musebook_airdropIs.getD 463 .bad = .store 8 1 (.reg 3) 0x68 := by decide +kernel
@[simp high] theorem musebook_airdropIs_464 : musebook_airdropIs.getD 464 .bad = .store 8 1 (.reg 7) 0x70 := by decide +kernel
@[simp high] theorem musebook_airdropIs_465 : musebook_airdropIs.getD 465 .bad = .store 8 1 (.reg 4) 0x78 := by decide +kernel
@[simp high] theorem musebook_airdropIs_466 : musebook_airdropIs.getD 466 .bad = .load 8 2 6 0x9 := by decide +kernel
@[simp high] theorem musebook_airdropIs_467 : musebook_airdropIs.getD 467 .bad = .load 8 3 6 0x11 := by decide +kernel
@[simp high] theorem musebook_airdropIs_468 : musebook_airdropIs.getD 468 .bad = .load 8 4 6 0x19 := by decide +kernel
@[simp high] theorem musebook_airdropIs_469 : musebook_airdropIs.getD 469 .bad = .load 8 6 6 0x21 := by decide +kernel
@[simp high] theorem musebook_airdropIs_470 : musebook_airdropIs.getD 470 .bad = .store 8 1 (.reg 2) 0x80 := by decide +kernel
@[simp high] theorem musebook_airdropIs_471 : musebook_airdropIs.getD 471 .bad = .store 8 1 (.reg 3) 0x88 := by decide +kernel
@[simp high] theorem musebook_airdropIs_472 : musebook_airdropIs.getD 472 .bad = .store 8 1 (.reg 4) 0x90 := by decide +kernel
@[simp high] theorem musebook_airdropIs_473 : musebook_airdropIs.getD 473 .bad = .store 8 1 (.reg 6) 0x98 := by decide +kernel
@[simp high] theorem musebook_airdropIs_474 : musebook_airdropIs.getD 474 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_airdropIs_475 : musebook_airdropIs.getD 475 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_476 : musebook_airdropIs.getD 476 .bad = .lddw 0 0x1200000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_477 : musebook_airdropIs.getD 477 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_478 : musebook_airdropIs.getD 478 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_479 : musebook_airdropIs.getD 479 .bad = .alu true 0xb0 0 (.reg 1) := by decide +kernel
@[simp high] theorem musebook_airdropIs_480 : musebook_airdropIs.getD 480 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_airdropIs_481 : musebook_airdropIs.getD 481 .bad = .lddw 0 0xb00000000 := by decide +kernel
@[simp high] theorem musebook_airdropIs_482 : musebook_airdropIs.getD 482 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_airdropIs_483 : musebook_airdropIs.getD 483 .bad = .exit := by decide +kernel

end Spec.Built
