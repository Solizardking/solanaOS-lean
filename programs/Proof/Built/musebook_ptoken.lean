import Spec.Sbpf

/-! musebook_ptoken.so: the build the theorems about `musebook_ptoken` are about (scripts/spec-gen.mjs). -/

namespace Spec.Built

def musebook_ptoken : Prog where
  code := #[
    0x0000000000001279, 0x00000003035802a5, 0x00000000000013bf, 0x0000000800000307, 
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
    0x000000ff00030715, 0x0000000000000118, 0x0000000400000000, 0x0000000003240005, 
    0x0000000000004771, 0x000000ff00030715, 0x0000000000000118, 0x0000000400000000, 
    0x00000000031f0005, 0x0000000000003771, 0x000000ff00030715, 0x0000000000000118, 
    0x0000000400000000, 0x00000000031a0005, 0x0000000100030235, 0x0000000000000118, 
    0x0000000300000000, 0x0000000003160005, 0x00000000000067bf, 0x0000000800000707, 
    0x000000000000270f, 0x0000000000086871, 0x0000000002c90815, 0x0000000102420815, 
    0x0000000900030235, 0x0000000000000118, 0x0000000300000000, 0x00000000030c0005, 
    0x0000000000096979, 0x00000002017f0815, 0x0000000300be0815, 0x0000000400030815, 
    0x0000000000000118, 0x0000000300000000, 0x0000000003050005, 0x0000000000013871, 
    0x0000000002b80815, 0x00000000000a1871, 0x0000000000030855, 0x0000000000000118, 
    0x0000000400000000, 0x0000000002fe0005, 0x0000000000024871, 0x0000000000030855, 
    0x0000000000000118, 0x0000000400000000, 0x0000000002f90005, 0x0000000000301879, 
    0x0000000000007079, 0x00000000fff80a7b, 0x0000000000381079, 0x00000000fff00a7b, 
    0x0000000000087079, 0x00000000ffe80a7b, 0x0000000000401079, 0x00000000ffe00a7b, 
    0x0000000000107079, 0x00000000ffd80a7b, 0x0000000000481079, 0x00000000ffd00a7b, 
    0x0000000000187079, 0x00000000ffc80a7b, 0x00000000fff8a579, 0x00000000000058af, 
    0x00000000fff0a079, 0x00000000ffe8a579, 0x00000000000050af, 0x00000000fff80a7b, 
    0x00000000000005bf, 0x00000000000080bf, 0x000000000000504f, 0x00000000fff00a7b, 
    0x00000000ffe0a879, 0x00000000ffd8a579, 0x00000000000058af, 0x00000000ffd0a079, 
    0x00000000ffc8a579, 0x00000000000050af, 0x00000000ffe80a7b, 0x00000000000005bf, 
    0x000000000000584f, 0x00000000fff0a079, 0x000000000000084f, 0x0000000002d10855, 
    0x0000000000581879, 0x0000003000030815, 0x0000000000000118, 0x0000000400000000, 
    0x0000000002cf0005, 0x0000000000284879, 0x0000000000007079, 0x00000000fff80a7b, 
    0x0000000000304079, 0x00000000ffe00a7b, 0x0000000000087079, 0x00000000ffd80a7b, 
    0x0000000000384079, 0x00000000ffd00a7b, 0x0000000000107079, 0x00000000ffc80a7b, 
    0x0000000000404079, 0x00000000ffe80a7b, 0x0000000000187079, 0x00000000fff00a7b, 
    0x00000000fff8a579, 0x00000000000058af, 0x00000000ffe0a079, 0x00000000ffd8a579, 
    0x00000000000050af, 0x00000000fff80a7b, 0x00000000000005bf, 0x00000000000080bf, 
    0x000000000000504f, 0x00000000ffe00a7b, 0x00000000ffd0a879, 0x00000000ffc8a579, 
    0x00000000000058af, 0x00000000ffe8a079, 0x00000000fff0a579, 0x00000000000050af, 
    0x00000000ffd80a7b, 0x00000000000005bf, 0x000000000000584f, 0x00000000ffe0a079, 
    0x000000000000084f, 0x0000000002a70855, 0x0000000000504879, 0x0000004800030815, 
    0x0000000000000118, 0x0000000400000000, 0x0000000002a50005, 0x0000000000784879, 
    0x0000000000083079, 0x00000000fff80a7b, 0x0000000000804079, 0x00000000ffd00a7b, 
    0x0000000000103079, 0x00000000ffc80a7b, 0x0000000000884079, 0x00000000ffe80a7b, 
    0x0000000000183079, 0x00000000fff00a7b, 0x0000000000904079, 0x00000000ffd80a7b, 
    0x0000000000203079, 0x00000000ffe00a7b, 0x00000000fff8a579, 0x00000000000058af, 
    0x00000000ffd0a079, 0x00000000ffc8a579, 0x00000000000050af, 0x00000000fff80a7b, 
    0x00000000000005bf, 0x00000000000080bf, 0x000000000000504f, 0x00000000ffd00a7b, 
    0x00000000ffe8a879, 0x00000000fff0a579, 0x00000000000058af, 0x00000000ffd8a079, 
    0x00000000ffe0a579, 0x00000000000050af, 0x00000000ffc80a7b, 0x00000000000005bf, 
    0x000000000000584f, 0x00000000ffd0a079, 0x000000000000084f, 0x00000000027d0855, 
    0x0000000000584879, 0x0000000000101079, 0x00000000fff80a7b, 0x0000000000604079, 
    0x00000000ffe80a7b, 0x0000000000181079, 0x00000000fff00a7b, 0x0000000000684079, 
    0x00000000ffd80a7b, 0x0000000000201079, 0x00000000ffe00a7b, 0x0000000000704079, 
    0x00000000ffc80a7b, 0x0000000000281079, 0x00000000ffd00a7b, 0x00000000fff8a579, 
    0x00000000000058af, 0x00000000ffe8a079, 0x00000000fff0a579, 0x00000000000050af, 
    0x00000000fff80a7b, 0x00000000000005bf, 0x00000000000080bf, 0x000000000000504f, 
    0x00000000ffe80a7b, 0x00000000ffd8a879, 0x00000000ffe0a579, 0x00000000000058af, 
    0x00000000ffc8a079, 0x00000000ffd0a579, 0x00000000000050af, 0x00000000fff00a7b, 
    0x00000000000005bf, 0x000000000000584f, 0x00000000ffe8a079, 0x000000000000084f, 
    0x0000000000030815, 0x0000000000000118, 0x0000000400000000, 0x0000000002580005, 
    0x0000000000984879, 0x0000000000c8892d, 0x0000000000801079, 0x00000000fff80a7b, 
    0x00000000000005bf, 0x000000000181592d, 0x000000000000981f, 0x000000000098847b, 
    0x00000000fff8a879, 0x000000000000981f, 0x000000000080817b, 0x00000000000000b7, 
    0x0000000000000095, 0x0000000000013871, 0x0000000001fe0815, 0x00000000000a1871, 
    0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 0x0000000002440005, 
    0x0000000000024871, 0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 
    0x00000000023f0005, 0x0000000000301879, 0x0000000000007079, 0x00000000ffd80a7b, 
    0x0000000000381079, 0x00000000ffe00a7b, 0x0000000000087079, 0x00000000ffc80a7b, 
    0x0000000000401079, 0x00000000ffd00a7b, 0x0000000000107079, 0x00000000fff00a7b, 
    0x0000000000481079, 0x00000000ffe80a7b, 0x0000000000187079, 0x00000000fff80a7b, 
    0x00000000ffd8a579, 0x00000000000058af, 0x00000000ffe0a079, 0x00000000ffc8a579, 
    0x00000000000050af, 0x00000000ffd80a7b, 0x00000000000005bf, 0x00000000000080bf, 
    0x000000000000504f, 0x00000000ffe00a7b, 0x00000000ffd0a879, 0x00000000fff0a579, 
    0x00000000000058af, 0x00000000ffe8a079, 0x00000000fff8a579, 0x00000000000050af, 
    0x00000000ffc80a7b, 0x00000000000005bf, 0x000000000000584f, 0x00000000ffe0a079, 
    0x000000000000084f, 0x0000000002170855, 0x0000000000581879, 0x0000004800030815, 
    0x0000000000000118, 0x0000000400000000, 0x0000000002150005, 0x0000000000284879, 
    0x0000000000007079, 0x00000000ffd80a7b, 0x0000000000304079, 0x00000000ffd00a7b, 
    0x0000000000087079, 0x00000000fff00a7b, 0x0000000000384079, 0x00000000ffe80a7b, 
    0x0000000000107079, 0x00000000fff80a7b, 0x0000000000404079, 0x00000000ffc80a7b, 
    0x0000000000187079, 0x00000000ffe00a7b, 0x00000000ffd8a579, 0x00000000000058af, 
    0x00000000ffd0a079, 0x00000000fff0a579, 0x00000000000050af, 0x00000000ffd80a7b, 
    0x00000000000005bf, 0x00000000000080bf, 0x000000000000504f, 0x00000000ffd00a7b, 
    0x00000000ffe8a879, 0x00000000fff8a579, 0x00000000000058af, 0x00000000ffc8a079, 
    0x00000000ffe0a579, 0x00000000000050af, 0x00000000fff00a7b, 0x00000000000005bf, 
    0x000000000000584f, 0x00000000ffd0a079, 0x000000000000084f, 0x0000000001ed0855, 
    0x0000000000504879, 0x0000004800030815, 0x0000000000000118, 0x0000000400000000, 
    0x0000000001eb0005, 0x0000000000801879, 0x0000000000083079, 0x00000000ffd80a7b, 
    0x0000000000881079, 0x00000000ffe80a7b, 0x0000000000103079, 0x00000000fff80a7b, 
    0x0000000000901079, 0x00000000ffc80a7b, 0x0000000000183079, 0x00000000ffe00a7b, 
    0x0000000000981079, 0x00000000fff00a7b, 0x0000000000203079, 0x00000000ffd00a7b, 
    0x00000000ffd8a579, 0x00000000000058af, 0x00000000ffe8a079, 0x00000000fff8a579, 
    0x00000000000050af, 0x00000000ffd80a7b, 0x00000000000005bf, 0x00000000000080bf, 
    0x000000000000504f, 0x00000000ffe80a7b, 0x00000000ffc8a879, 0x00000000ffe0a579, 
    0x00000000000058af, 0x00000000fff0a079, 0x00000000ffd0a579, 0x00000000000050af, 
    0x00000000fff80a7b, 0x00000000000005bf, 0x000000000000584f, 0x00000000ffe8a079, 
    0x000000000000084f, 0x0000000001c30855, 0x0000000000601879, 0x0000000000584079, 
    0x00000000ffd80a7b, 0x0000000000681079, 0x00000000ffc80a7b, 0x0000000000604079, 
    0x00000000ffe00a7b, 0x0000000000701079, 0x00000000fff00a7b, 0x0000000000684079, 
    0x00000000ffd00a7b, 0x0000000000781079, 0x00000000fff80a7b, 0x0000000000704079, 
    0x00000000ffe80a7b, 0x00000000ffd8a579, 0x00000000000058af, 0x00000000ffc8a079, 
    0x00000000ffe0a579, 0x00000000000050af, 0x00000000ffd80a7b, 0x00000000000005bf, 
    0x00000000000080bf, 0x000000000000504f, 0x00000000ffc80a7b, 0x00000000fff0a879, 
    0x00000000ffd0a579, 0x00000000000058af, 0x00000000fff8a079, 0x00000000ffe8a579, 
    0x00000000000050af, 0x00000000ffe00a7b, 0x00000000000005bf, 0x000000000000584f, 
    0x00000000ffc8a079, 0x000000000000084f, 0x0000000000030815, 0x0000000000000118, 
    0x0000000400000000, 0x00000000019e0005, 0x0000000000a01879, 0x00000000000e892d, 
    0x0000000000984079, 0x00000000ffd80a7b, 0x00000000000080bf, 0x000000000000901f, 
    0x00000000fff00a7b, 0x00000000ffd8a879, 0x000000000000980f, 0x00000000ffd8a079, 
    0x0000000000c2802d, 0x00000000fff0a579, 0x0000000000a0517b, 0x000000000098847b, 
    0x00000000000000b7, 0x0000000000000095, 0x0000000000000018, 0x0000000600000000, 
    0x0000000000000095, 0x0000000000013871, 0x00000000013e0815, 0x00000000000a1871, 
    0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 0x0000000001840005, 
    0x0000000000024871, 0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 
    0x00000000017f0005, 0x0000000000301879, 0x0000000000007079, 0x00000000ffd00a7b, 
    0x0000000000381079, 0x00000000fff80a7b, 0x0000000000087079, 0x00000000ffe80a7b, 
    0x0000000000401079, 0x00000000ffe00a7b, 0x0000000000107079, 0x00000000ffc80a7b, 
    0x0000000000481079, 0x00000000ffd80a7b, 0x0000000000187079, 0x00000000fff00a7b, 
    0x00000000ffd0a579, 0x00000000000058af, 0x00000000fff8a079, 0x00000000ffe8a579, 
    0x00000000000050af, 0x00000000ffd00a7b, 0x00000000000005bf, 0x00000000000080bf, 
    0x000000000000504f, 0x00000000fff80a7b, 0x00000000ffe0a879, 0x00000000ffc8a579, 
    0x00000000000058af, 0x00000000ffd8a079, 0x00000000fff0a579, 0x00000000000050af, 
    0x00000000ffe80a7b, 0x00000000000005bf, 0x000000000000584f, 0x00000000fff8a079, 
    0x000000000000084f, 0x0000000001570855, 0x0000000000581879, 0x0000003000030815, 
    0x0000000000000118, 0x0000000400000000, 0x0000000001550005, 0x0000000000284879, 
    0x0000000000007079, 0x00000000ffd00a7b, 0x0000000000304079, 0x00000000ffe00a7b, 
    0x0000000000087079, 0x00000000ffc80a7b, 0x0000000000384079, 0x00000000ffd80a7b, 
    0x0000000000107079, 0x00000000fff00a7b, 0x0000000000404079, 0x00000000ffe80a7b, 
    0x0000000000187079, 0x00000000fff80a7b, 0x00000000ffd0a579, 0x00000000000058af, 
    0x00000000ffe0a079, 0x00000000ffc8a579, 0x00000000000050af, 0x00000000ffd00a7b, 
    0x00000000000005bf, 0x00000000000080bf, 0x000000000000504f, 0x00000000ffe00a7b, 
    0x00000000ffd8a879, 0x00000000fff0a579, 0x00000000000058af, 0x00000000ffe8a079, 
    0x00000000fff8a579, 0x00000000000050af, 0x00000000ffc80a7b, 0x00000000000005bf, 
    0x000000000000584f, 0x00000000ffe0a079, 0x000000000000084f, 0x00000000012d0855, 
    0x0000000000504879, 0x0000004800030815, 0x0000000000000118, 0x0000000400000000, 
    0x00000000012b0005, 0x0000000000601879, 0x0000000000083079, 0x00000000ffd00a7b, 
    0x0000000000681079, 0x00000000ffd80a7b, 0x0000000000103079, 0x00000000fff00a7b, 
    0x0000000000701079, 0x00000000ffe80a7b, 0x0000000000183079, 0x00000000fff80a7b, 
    0x0000000000781079, 0x00000000ffc80a7b, 0x0000000000203079, 0x00000000ffe00a7b, 
    0x00000000ffd0a579, 0x00000000000058af, 0x00000000ffd8a079, 0x00000000fff0a579, 
    0x00000000000050af, 0x00000000ffd00a7b, 0x00000000000005bf, 0x00000000000080bf, 
    0x000000000000504f, 0x00000000ffd80a7b, 0x00000000ffe8a879, 0x00000000fff8a579, 
    0x00000000000058af, 0x00000000ffc8a079, 0x00000000ffe0a579, 0x00000000000050af, 
    0x00000000fff00a7b, 0x00000000000005bf, 0x000000000000584f, 0x00000000ffd8a079, 
    0x000000000000084f, 0x0000000001030855, 0x0000000000584879, 0x0000000000101079, 
    0x00000000ffd00a7b, 0x0000000000604079, 0x00000000ffe80a7b, 0x0000000000181079, 
    0x00000000fff80a7b, 0x0000000000684079, 0x00000000ffc80a7b, 0x0000000000201079, 
    0x00000000ffe00a7b, 0x0000000000704079, 0x00000000fff00a7b, 0x0000000000281079, 
    0x00000000ffd80a7b, 0x00000000ffd0a579, 0x00000000000058af, 0x00000000ffe8a079, 
    0x00000000fff8a579, 0x00000000000050af, 0x00000000ffd00a7b, 0x00000000000005bf, 
    0x00000000000080bf, 0x000000000000504f, 0x00000000ffe80a7b, 0x00000000ffc8a879, 
    0x00000000ffe0a579, 0x00000000000058af, 0x00000000fff0a079, 0x00000000ffd8a579, 
    0x00000000000050af, 0x00000000fff80a7b, 0x00000000000005bf, 0x000000000000584f, 
    0x00000000ffe8a079, 0x000000000000084f, 0x0000000000030815, 0x0000000000000118, 
    0x0000000400000000, 0x0000000000de0005, 0x0000000000801879, 0x00000000000080bf, 
    0x000000000000900f, 0x00000000ffd00a7b, 0x00000000000005bf, 0x000000000007582d, 
    0x0000000000984879, 0x000000000000890f, 0x000000000004982d, 0x000000000080517b, 
    0x000000000098947b, 0x00000000000000b7, 0x0000000000000095, 0x0000000000000018, 
    0x0000001800000000, 0x0000000000000095, 0x0000000000091871, 0x0000000000810815, 
    0x00000000000a1871, 0x0000000000030855, 0x0000000000000118, 0x0000000400000000, 
    0x0000000000c70005, 0x0000000000301879, 0x0000000000007979, 0x0000000000381079, 
    0x00000000ffc80a7b, 0x0000000000087079, 0x00000000ffe00a7b, 0x0000000000401079, 
    0x00000000fff00a7b, 0x0000000000107079, 0x00000000ffd80a7b, 0x0000000000481079, 
    0x00000000fff80a7b, 0x0000000000187079, 0x00000000ffe80a7b, 0x00000000000098af, 
    0x00000000ffc8a979, 0x00000000ffe0a579, 0x00000000000059af, 0x00000000000080bf, 
    0x000000000000904f, 0x00000000ffd00a7b, 0x00000000fff0a979, 0x00000000ffd8a579, 
    0x00000000000059af, 0x00000000fff8a879, 0x00000000ffe8a579, 0x00000000000058af, 
    0x000000000000894f, 0x00000000ffd0a879, 0x000000000000984f, 0x0000000000a50855, 
    0x0000000000581879, 0x0000004800030815, 0x0000000000000118, 0x0000000400000000, 
    0x0000000000a30005, 0x0000000000601879, 0x0000000000681979, 0x0000000000701079, 
    0x00000000ffc80a7b, 0x0000000000781079, 0x00000000ffe00a7b, 0x000000000000984f, 
    0x00000000ffc8a979, 0x00000000ffe0a579, 0x000000000000594f, 0x000000000000984f, 
    0x0000000000840855, 0x0000000000284879, 0x0000000000007979, 0x0000000000304079, 
    0x00000000fff00a7b, 0x0000000000087079, 0x00000000ffd80a7b, 0x0000000000384079, 
    0x00000000fff80a7b, 0x0000000000107079, 0x00000000ffe80a7b, 0x0000000000404079, 
    0x00000000ffd00a7b, 0x0000000000187079, 0x00000000ffc80a7b, 0x00000000000098af, 
    0x00000000fff0a979, 0x00000000ffd8a579, 0x00000000000059af, 0x00000000000080bf, 
    0x000000000000904f, 0x00000000ffe00a7b, 0x00000000fff8a979, 0x00000000ffe8a579, 
    0x00000000000059af, 0x00000000ffd0a879, 0x00000000ffc8a579, 0x00000000000058af, 
    0x000000000000894f, 0x00000000ffe0a879, 0x000000000000984f, 0x0000000000750855, 
    0x0000000000504879, 0x0000003000030815, 0x0000000000000118, 0x0000000400000000, 
    0x0000000000730005, 0x0000000000584879, 0x0000000000604979, 0x0000000000684079, 
    0x00000000fff00a7b, 0x0000000000704079, 0x00000000ffd80a7b, 0x000000000000984f, 
    0x00000000fff0a979, 0x00000000ffd8a579, 0x000000000000594f, 0x000000000000984f, 
    0x0000000000190815, 0x0000000000084879, 0x0000000000104979, 0x0000000000184079, 
    0x00000000fff80a7b, 0x0000000000204079, 0x00000000ffe80a7b, 0x000000000060817b, 
    0x000000000068917b, 0x00000000fff8a579, 0x000000000070517b, 0x00000000ffe8a579, 
    0x000000000078517b, 0x0000000000083879, 0x0000000000103979, 0x0000000000183079, 
    0x00000000ffd00a7b, 0x0000000000203379, 0x000000000080817b, 0x000000000088917b, 
    0x00000000ffd0a579, 0x000000000090517b, 0x000000000098317b, 0x0000000000a0017a, 
    0x00000000000000b7, 0x0000000000000095, 0x0000000000000018, 0x0000000a00000000, 
    0x0000000000000095, 0x0000000000000018, 0x0000000800000000, 0x0000000000000095, 
    0x0000000200030235, 0x0000000000000118, 0x0000000300000000, 0x0000000000440005, 
    0x0000000000091271, 0x0000000000030255, 0x0000000000000118, 0x0000000800000000, 
    0x00000000003f0005, 0x00000000000a1271, 0x0000000000030255, 0x0000000000000118, 
    0x0000000400000000, 0x00000000003a0005, 0x0000000000014271, 0x0000000000030255, 
    0x0000000000000118, 0x0000000800000000, 0x0000000000350005, 0x0000000000301279, 
    0x0000000000007379, 0x0000000000381879, 0x0000000000087979, 0x0000000000401079, 
    0x00000000ffc80a7b, 0x0000000000107079, 0x00000000ffe00a7b, 0x0000000000481079, 
    0x00000000fff00a7b, 0x0000000000187779, 0x00000000000032af, 0x00000000000098af, 
    0x000000000000824f, 0x00000000ffc8a379, 0x00000000ffe0a579, 0x00000000000053af, 
    0x00000000000007af, 0x000000000000734f, 0x000000000000324f, 0x00000000001d0255, 
    0x0000000000581279, 0x0000003000030215, 0x0000000000000118, 0x0000000400000000, 
    0x00000000001b0005, 0x0000000000601279, 0x0000000000681379, 0x0000000000701779, 
    0x0000000000781879, 0x000000000000324f, 0x000000000000874f, 0x000000000000724f, 
    0x0000000000030215, 0x0000000000000018, 0x0000000900000000, 0x0000000000000095, 
    0x0000000000096271, 0x0000000000084379, 0x0000000000104679, 0x0000000000184779, 
    0x0000000000204479, 0x000000000060317b, 0x000000000068617b, 0x000000000070717b, 
    0x000000000078417b, 0x000000000080017a, 0x000000000088217b, 0x00000000000000b7, 
    0x0000000000000095, 0x0000000000000018, 0x0000001200000000, 0x0000000000000095, 
    0x00000000000010bf, 0x0000000000000095, 0x0000000000000018, 0x0000000b00000000, 
    0x0000000000000095]
  ro := ⟨#[]⟩
  entry := 0

@[simp] theorem musebook_ptoken_entry : musebook_ptoken.entry = 0 := rfl

/-- The decoded instructions. -/
def musebook_ptokenIs : Array Insn := #[
    .load 8 2 1 0x0,
    .jmp true 0xa0 2 (.imm 0x3) 858,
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
    .ja 856,
    .load 1 7 4 0x0,
    .jmp true 0x10 7 (.imm 0xff) 57,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 1 7 3 0x0,
    .jmp true 0x10 7 (.imm 0xff) 62,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .jmp true 0x30 2 (.imm 0x1) 66,
    .lddw 1 0x300000000,
    .bad,
    .ja 856,
    .alu true 0xb0 7 (.reg 6),
    .alu true 0x0 7 (.imm 0x8),
    .alu true 0x0 7 (.reg 2),
    .load 1 8 6 0x8,
    .jmp true 0x10 8 (.imm 0x0) 784,
    .jmp true 0x10 8 (.imm 0x1) 650,
    .jmp true 0x30 2 (.imm 0x9) 76,
    .lddw 1 0x300000000,
    .bad,
    .ja 856,
    .load 8 9 6 0x9,
    .jmp true 0x10 8 (.imm 0x2) 461,
    .jmp true 0x10 8 (.imm 0x3) 269,
    .jmp true 0x10 8 (.imm 0x4) 83,
    .lddw 1 0x300000000,
    .bad,
    .ja 856,
    .load 1 8 3 0x1,
    .jmp true 0x10 8 (.imm 0x0) 781,
    .load 1 8 1 0xa,
    .jmp true 0x50 8 (.imm 0x0) 90,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 1 8 4 0x2,
    .jmp true 0x50 8 (.imm 0x0) 95,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x30,
    .load 8 0 7 0x0,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 1 0x38,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 8 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff0,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 1 0x58,
    .jmp true 0x10 8 (.imm 0x30) 137,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 4 0x28,
    .load 8 0 7 0x0,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x30,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 4 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 4 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 8 10 0xffffffffffffffd0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe0,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 4 0x50,
    .jmp true 0x10 8 (.imm 0x48) 179,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 4 0x78,
    .load 8 0 3 0x8,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x80,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 3 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 4 0x88,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 3 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x90,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 3 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 8 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd0,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 4 0x58,
    .load 8 0 1 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x60,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 1 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x68,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 4 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 1 0x28,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 8 10 0xffffffffffffffd8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x10 8 (.imm 0x0) 256,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 4 0x98,
    .jmp true 0x20 9 (.reg 8) 458,
    .load 8 0 1 0x80,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .jmp true 0x20 9 (.reg 5) 647,
    .alu true 0x10 8 (.reg 9),
    .store 8 4 (.reg 8) 0x98,
    .load 8 8 10 0xfffffffffffffff8,
    .alu true 0x10 8 (.reg 9),
    .store 8 1 (.reg 8) 0x80,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .load 1 8 3 0x1,
    .jmp true 0x10 8 (.imm 0x0) 781,
    .load 1 8 1 0xa,
    .jmp true 0x50 8 (.imm 0x0) 276,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 1 8 4 0x2,
    .jmp true 0x50 8 (.imm 0x0) 281,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x30,
    .load 8 0 7 0x0,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 8 10 0xffffffffffffffd0,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe0,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 1 0x58,
    .jmp true 0x10 8 (.imm 0x48) 323,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 4 0x28,
    .load 8 0 7 0x0,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 4 0x30,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd0,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 8 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd0,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 4 0x50,
    .jmp true 0x10 8 (.imm 0x48) 365,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x80,
    .load 8 0 3 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x88,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 3 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 1 0x90,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 3 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x98,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 3 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 8 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 1 0x60,
    .load 8 0 4 0x58,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x68,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 4 0x60,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x70,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x68,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 1 0x78,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 8 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff8,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffc8,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x10 8 (.imm 0x0) 442,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0xa0,
    .jmp true 0x20 9 (.reg 8) 458,
    .load 8 0 4 0x98,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x10 0 (.reg 9),
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 8 10 0xffffffffffffffd8,
    .alu true 0x0 8 (.reg 9),
    .load 8 0 10 0xffffffffffffffd8,
    .jmp true 0x20 0 (.reg 8) 647,
    .load 8 5 10 0xfffffffffffffff0,
    .store 8 1 (.reg 5) 0xa0,
    .store 8 4 (.reg 8) 0x98,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .lddw 0 0x600000000,
    .bad,
    .exit,
    .load 1 8 3 0x1,
    .jmp true 0x10 8 (.imm 0x0) 781,
    .load 1 8 1 0xa,
    .jmp true 0x50 8 (.imm 0x0) 468,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 1 8 4 0x2,
    .jmp true 0x50 8 (.imm 0x0) 473,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x30,
    .load 8 0 7 0x0,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 1 0x38,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff8,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 8 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff8,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 1 0x58,
    .jmp true 0x10 8 (.imm 0x30) 515,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 4 0x28,
    .load 8 0 7 0x0,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 4 0x30,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 4 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 8 10 0xffffffffffffffd8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe0,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 4 0x50,
    .jmp true 0x10 8 (.imm 0x48) 557,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x60,
    .load 8 0 3 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 1 0x68,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 3 0x10,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 1 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 3 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 1 0x78,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 3 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd8,
    .load 8 5 10 0xfffffffffffffff0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 8 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffd8,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 4 0x58,
    .load 8 0 1 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 4 0x60,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 1 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x68,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 1 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 4 0x70,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 1 0x28,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 5 10 0xffffffffffffffd0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .load 8 5 10 0xfffffffffffffff8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 5),
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 8 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 8 (.reg 5),
    .load 8 0 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 0 (.reg 5),
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .alu true 0xb0 5 (.reg 0),
    .alu true 0x40 8 (.reg 5),
    .load 8 0 10 0xffffffffffffffe8,
    .alu true 0x40 8 (.reg 0),
    .jmp true 0x10 8 (.imm 0x0) 634,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x80,
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x0 0 (.reg 9),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .alu true 0xb0 5 (.reg 0),
    .jmp true 0x20 8 (.reg 5) 647,
    .load 8 8 4 0x98,
    .alu true 0x0 9 (.reg 8),
    .jmp true 0x20 8 (.reg 9) 647,
    .store 8 1 (.reg 5) 0x80,
    .store 8 4 (.reg 9) 0x98,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .lddw 0 0x1800000000,
    .bad,
    .exit,
    .load 1 8 1 0x9,
    .jmp true 0x10 8 (.imm 0x0) 781,
    .load 1 8 1 0xa,
    .jmp true 0x50 8 (.imm 0x0) 657,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x30,
    .load 8 9 7 0x0,
    .load 8 0 1 0x38,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 9 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xfffffffffffffff8,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xffffffffffffffd0,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 1 0x58,
    .jmp true 0x10 8 (.imm 0x48) 693,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 1 0x60,
    .load 8 9 1 0x68,
    .load 8 0 1 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 1 0x78,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .alu true 0x40 8 (.reg 9),
    .load 8 9 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0x40 9 (.reg 5),
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 837,
    .load 8 8 4 0x28,
    .load 8 9 7 0x0,
    .load 8 0 4 0x30,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 7 0x8,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .load 8 0 4 0x38,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .load 8 0 4 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 0 7 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .alu true 0xa0 8 (.reg 9),
    .load 8 9 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0xa0 9 (.reg 5),
    .alu true 0xb0 0 (.reg 8),
    .alu true 0x40 0 (.reg 9),
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 9 10 0xfffffffffffffff8,
    .load 8 5 10 0xffffffffffffffe8,
    .alu true 0xa0 9 (.reg 5),
    .load 8 8 10 0xffffffffffffffd0,
    .load 8 5 10 0xffffffffffffffc8,
    .alu true 0xa0 8 (.reg 5),
    .alu true 0x40 9 (.reg 8),
    .load 8 8 10 0xffffffffffffffe0,
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x50 8 (.imm 0x0) 853,
    .load 8 8 4 0x50,
    .jmp true 0x10 8 (.imm 0x30) 741,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 8 4 0x58,
    .load 8 9 4 0x60,
    .load 8 0 4 0x68,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 0 4 0x70,
    .store 8 10 (.reg 0) 0xffffffffffffffd8,
    .alu true 0x40 8 (.reg 9),
    .load 8 9 10 0xfffffffffffffff0,
    .load 8 5 10 0xffffffffffffffd8,
    .alu true 0x40 9 (.reg 5),
    .alu true 0x40 8 (.reg 9),
    .jmp true 0x10 8 (.imm 0x0) 778,
    .load 8 8 4 0x8,
    .load 8 9 4 0x10,
    .load 8 0 4 0x18,
    .store 8 10 (.reg 0) 0xfffffffffffffff8,
    .load 8 0 4 0x20,
    .store 8 10 (.reg 0) 0xffffffffffffffe8,
    .store 8 1 (.reg 8) 0x60,
    .store 8 1 (.reg 9) 0x68,
    .load 8 5 10 0xfffffffffffffff8,
    .store 8 1 (.reg 5) 0x70,
    .load 8 5 10 0xffffffffffffffe8,
    .store 8 1 (.reg 5) 0x78,
    .load 8 8 3 0x8,
    .load 8 9 3 0x10,
    .load 8 0 3 0x18,
    .store 8 10 (.reg 0) 0xffffffffffffffd0,
    .load 8 3 3 0x20,
    .store 8 1 (.reg 8) 0x80,
    .store 8 1 (.reg 9) 0x88,
    .load 8 5 10 0xffffffffffffffd0,
    .store 8 1 (.reg 5) 0x90,
    .store 8 1 (.reg 3) 0x98,
    .store 8 1 (.imm 0x0) 0xa0,
    .alu true 0xb0 0 (.imm 0x0),
    .exit,
    .lddw 0 0xa00000000,
    .bad,
    .exit,
    .lddw 0 0x800000000,
    .bad,
    .exit,
    .jmp true 0x30 2 (.imm 0x2) 788,
    .lddw 1 0x300000000,
    .bad,
    .ja 856,
    .load 1 2 1 0x9,
    .jmp true 0x50 2 (.imm 0x0) 793,
    .lddw 1 0x800000000,
    .bad,
    .ja 856,
    .load 1 2 1 0xa,
    .jmp true 0x50 2 (.imm 0x0) 798,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 1 2 4 0x1,
    .jmp true 0x50 2 (.imm 0x0) 803,
    .lddw 1 0x800000000,
    .bad,
    .ja 856,
    .load 8 2 1 0x30,
    .load 8 3 7 0x0,
    .load 8 8 1 0x38,
    .load 8 9 7 0x8,
    .load 8 0 1 0x40,
    .store 8 10 (.reg 0) 0xffffffffffffffc8,
    .load 8 0 7 0x10,
    .store 8 10 (.reg 0) 0xffffffffffffffe0,
    .load 8 0 1 0x48,
    .store 8 10 (.reg 0) 0xfffffffffffffff0,
    .load 8 7 7 0x18,
    .alu true 0xa0 2 (.reg 3),
    .alu true 0xa0 8 (.reg 9),
    .alu true 0x40 2 (.reg 8),
    .load 8 3 10 0xffffffffffffffc8,
    .load 8 5 10 0xffffffffffffffe0,
    .alu true 0xa0 3 (.reg 5),
    .alu true 0xa0 7 (.reg 0),
    .alu true 0x40 3 (.reg 7),
    .alu true 0x40 2 (.reg 3),
    .jmp true 0x50 2 (.imm 0x0) 853,
    .load 8 2 1 0x58,
    .jmp true 0x10 2 (.imm 0x30) 829,
    .lddw 1 0x400000000,
    .bad,
    .ja 856,
    .load 8 2 1 0x60,
    .load 8 3 1 0x68,
    .load 8 7 1 0x70,
    .load 8 8 1 0x78,
    .alu true 0x40 2 (.reg 3),
    .alu true 0x40 7 (.reg 8),
    .alu true 0x40 2 (.reg 7),
    .jmp true 0x10 2 (.imm 0x0) 840,
    .lddw 0 0x900000000,
    .bad,
    .exit,
    .load 1 2 6 0x9,
    .load 8 3 4 0x8,
    .load 8 6 4 0x10,
    .load 8 7 4 0x18,
    .load 8 4 4 0x20,
    .store 8 1 (.reg 3) 0x60,
    .store 8 1 (.reg 6) 0x68,
    .store 8 1 (.reg 7) 0x70,
    .store 8 1 (.reg 4) 0x78,
    .store 8 1 (.imm 0x0) 0x80,
    .store 8 1 (.reg 2) 0x88,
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
theorem musebook_ptoken_insns : musebook_ptoken.insns = musebook_ptokenIs := by decide +kernel

/-! Each instruction, for `simp` to find by its index. -/
@[simp high] theorem musebook_ptokenIs_0 : musebook_ptokenIs.getD 0 .bad = .load 8 2 1 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_1 : musebook_ptokenIs.getD 1 .bad = .jmp true 0xa0 2 (.imm 0x3) 858 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_2 : musebook_ptokenIs.getD 2 .bad = .alu true 0xb0 3 (.reg 1) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_3 : musebook_ptokenIs.getD 3 .bad = .alu true 0x0 3 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_4 : musebook_ptokenIs.getD 4 .bad = .load 1 4 1 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_5 : musebook_ptokenIs.getD 5 .bad = .jmp true 0x10 4 (.imm 0xff) 9 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_6 : musebook_ptokenIs.getD 6 .bad = .alu true 0xb0 4 (.reg 1) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_7 : musebook_ptokenIs.getD 7 .bad = .alu true 0x0 4 (.imm 0x10) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_8 : musebook_ptokenIs.getD 8 .bad = .ja 14 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_9 : musebook_ptokenIs.getD 9 .bad = .load 8 4 1 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_10 : musebook_ptokenIs.getD 10 .bad = .alu true 0x0 4 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_11 : musebook_ptokenIs.getD 11 .bad = .alu true 0x50 4 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_12 : musebook_ptokenIs.getD 12 .bad = .alu true 0x0 3 (.reg 4) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_13 : musebook_ptokenIs.getD 13 .bad = .alu true 0xb0 4 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_14 : musebook_ptokenIs.getD 14 .bad = .load 1 3 4 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_15 : musebook_ptokenIs.getD 15 .bad = .jmp true 0x10 3 (.imm 0xff) 19 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_16 : musebook_ptokenIs.getD 16 .bad = .alu true 0xb0 3 (.reg 4) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_17 : musebook_ptokenIs.getD 17 .bad = .alu true 0x0 3 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_18 : musebook_ptokenIs.getD 18 .bad = .ja 23 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_19 : musebook_ptokenIs.getD 19 .bad = .load 8 3 4 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_20 : musebook_ptokenIs.getD 20 .bad = .alu true 0x0 3 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_21 : musebook_ptokenIs.getD 21 .bad = .alu true 0x50 3 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_22 : musebook_ptokenIs.getD 22 .bad = .alu true 0x0 3 (.reg 4) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_23 : musebook_ptokenIs.getD 23 .bad = .load 1 6 3 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_24 : musebook_ptokenIs.getD 24 .bad = .jmp true 0x10 6 (.imm 0xff) 28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_25 : musebook_ptokenIs.getD 25 .bad = .alu true 0xb0 6 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_26 : musebook_ptokenIs.getD 26 .bad = .alu true 0x0 6 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_27 : musebook_ptokenIs.getD 27 .bad = .ja 32 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_28 : musebook_ptokenIs.getD 28 .bad = .load 8 6 3 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_29 : musebook_ptokenIs.getD 29 .bad = .alu true 0x0 6 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_30 : musebook_ptokenIs.getD 30 .bad = .alu true 0x50 6 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_31 : musebook_ptokenIs.getD 31 .bad = .alu true 0x0 6 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_32 : musebook_ptokenIs.getD 32 .bad = .alu true 0x0 2 (.imm 0xfffffffffffffffd) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_33 : musebook_ptokenIs.getD 33 .bad = .jmp true 0x10 2 (.imm 0x0) 46 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_34 : musebook_ptokenIs.getD 34 .bad = .load 1 7 6 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_35 : musebook_ptokenIs.getD 35 .bad = .jmp true 0x10 7 (.imm 0xff) 39 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_36 : musebook_ptokenIs.getD 36 .bad = .alu true 0xb0 7 (.reg 6) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_37 : musebook_ptokenIs.getD 37 .bad = .alu true 0x0 7 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_38 : musebook_ptokenIs.getD 38 .bad = .ja 43 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_39 : musebook_ptokenIs.getD 39 .bad = .load 8 7 6 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_40 : musebook_ptokenIs.getD 40 .bad = .alu true 0x0 7 (.imm 0x2867) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_41 : musebook_ptokenIs.getD 41 .bad = .alu true 0x50 7 (.imm 0xfffffffffffffff8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_42 : musebook_ptokenIs.getD 42 .bad = .alu true 0x0 7 (.reg 6) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_43 : musebook_ptokenIs.getD 43 .bad = .alu true 0x0 2 (.imm 0xffffffffffffffff) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_44 : musebook_ptokenIs.getD 44 .bad = .alu true 0xb0 6 (.reg 7) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_45 : musebook_ptokenIs.getD 45 .bad = .ja 33 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_46 : musebook_ptokenIs.getD 46 .bad = .load 8 2 6 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_47 : musebook_ptokenIs.getD 47 .bad = .load 1 7 1 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_48 : musebook_ptokenIs.getD 48 .bad = .jmp true 0x10 7 (.imm 0xff) 52 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_49 : musebook_ptokenIs.getD 49 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_50 : musebook_ptokenIs.getD 50 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_51 : musebook_ptokenIs.getD 51 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_52 : musebook_ptokenIs.getD 52 .bad = .load 1 7 4 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_53 : musebook_ptokenIs.getD 53 .bad = .jmp true 0x10 7 (.imm 0xff) 57 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_54 : musebook_ptokenIs.getD 54 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_55 : musebook_ptokenIs.getD 55 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_56 : musebook_ptokenIs.getD 56 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_57 : musebook_ptokenIs.getD 57 .bad = .load 1 7 3 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_58 : musebook_ptokenIs.getD 58 .bad = .jmp true 0x10 7 (.imm 0xff) 62 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_59 : musebook_ptokenIs.getD 59 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_60 : musebook_ptokenIs.getD 60 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_61 : musebook_ptokenIs.getD 61 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_62 : musebook_ptokenIs.getD 62 .bad = .jmp true 0x30 2 (.imm 0x1) 66 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_63 : musebook_ptokenIs.getD 63 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_64 : musebook_ptokenIs.getD 64 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_65 : musebook_ptokenIs.getD 65 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_66 : musebook_ptokenIs.getD 66 .bad = .alu true 0xb0 7 (.reg 6) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_67 : musebook_ptokenIs.getD 67 .bad = .alu true 0x0 7 (.imm 0x8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_68 : musebook_ptokenIs.getD 68 .bad = .alu true 0x0 7 (.reg 2) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_69 : musebook_ptokenIs.getD 69 .bad = .load 1 8 6 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_70 : musebook_ptokenIs.getD 70 .bad = .jmp true 0x10 8 (.imm 0x0) 784 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_71 : musebook_ptokenIs.getD 71 .bad = .jmp true 0x10 8 (.imm 0x1) 650 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_72 : musebook_ptokenIs.getD 72 .bad = .jmp true 0x30 2 (.imm 0x9) 76 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_73 : musebook_ptokenIs.getD 73 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_74 : musebook_ptokenIs.getD 74 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_75 : musebook_ptokenIs.getD 75 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_76 : musebook_ptokenIs.getD 76 .bad = .load 8 9 6 0x9 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_77 : musebook_ptokenIs.getD 77 .bad = .jmp true 0x10 8 (.imm 0x2) 461 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_78 : musebook_ptokenIs.getD 78 .bad = .jmp true 0x10 8 (.imm 0x3) 269 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_79 : musebook_ptokenIs.getD 79 .bad = .jmp true 0x10 8 (.imm 0x4) 83 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_80 : musebook_ptokenIs.getD 80 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_81 : musebook_ptokenIs.getD 81 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_82 : musebook_ptokenIs.getD 82 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_83 : musebook_ptokenIs.getD 83 .bad = .load 1 8 3 0x1 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_84 : musebook_ptokenIs.getD 84 .bad = .jmp true 0x10 8 (.imm 0x0) 781 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_85 : musebook_ptokenIs.getD 85 .bad = .load 1 8 1 0xa := by decide +kernel
@[simp high] theorem musebook_ptokenIs_86 : musebook_ptokenIs.getD 86 .bad = .jmp true 0x50 8 (.imm 0x0) 90 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_87 : musebook_ptokenIs.getD 87 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_88 : musebook_ptokenIs.getD 88 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_89 : musebook_ptokenIs.getD 89 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_90 : musebook_ptokenIs.getD 90 .bad = .load 1 8 4 0x2 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_91 : musebook_ptokenIs.getD 91 .bad = .jmp true 0x50 8 (.imm 0x0) 95 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_92 : musebook_ptokenIs.getD 92 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_93 : musebook_ptokenIs.getD 93 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_94 : musebook_ptokenIs.getD 94 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_95 : musebook_ptokenIs.getD 95 .bad = .load 8 8 1 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_96 : musebook_ptokenIs.getD 96 .bad = .load 8 0 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_97 : musebook_ptokenIs.getD 97 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_98 : musebook_ptokenIs.getD 98 .bad = .load 8 0 1 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_99 : musebook_ptokenIs.getD 99 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_100 : musebook_ptokenIs.getD 100 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_101 : musebook_ptokenIs.getD 101 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_102 : musebook_ptokenIs.getD 102 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_103 : musebook_ptokenIs.getD 103 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_104 : musebook_ptokenIs.getD 104 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_105 : musebook_ptokenIs.getD 105 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_106 : musebook_ptokenIs.getD 106 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_107 : musebook_ptokenIs.getD 107 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_108 : musebook_ptokenIs.getD 108 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_109 : musebook_ptokenIs.getD 109 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_110 : musebook_ptokenIs.getD 110 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_111 : musebook_ptokenIs.getD 111 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_112 : musebook_ptokenIs.getD 112 .bad = .load 8 0 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_113 : musebook_ptokenIs.getD 113 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_114 : musebook_ptokenIs.getD 114 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_115 : musebook_ptokenIs.getD 115 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_116 : musebook_ptokenIs.getD 116 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_117 : musebook_ptokenIs.getD 117 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_118 : musebook_ptokenIs.getD 118 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_119 : musebook_ptokenIs.getD 119 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_120 : musebook_ptokenIs.getD 120 .bad = .load 8 8 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_121 : musebook_ptokenIs.getD 121 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_122 : musebook_ptokenIs.getD 122 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_123 : musebook_ptokenIs.getD 123 .bad = .load 8 0 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_124 : musebook_ptokenIs.getD 124 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_125 : musebook_ptokenIs.getD 125 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_126 : musebook_ptokenIs.getD 126 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_127 : musebook_ptokenIs.getD 127 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_128 : musebook_ptokenIs.getD 128 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_129 : musebook_ptokenIs.getD 129 .bad = .load 8 0 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_130 : musebook_ptokenIs.getD 130 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_131 : musebook_ptokenIs.getD 131 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_132 : musebook_ptokenIs.getD 132 .bad = .load 8 8 1 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_133 : musebook_ptokenIs.getD 133 .bad = .jmp true 0x10 8 (.imm 0x30) 137 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_134 : musebook_ptokenIs.getD 134 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_135 : musebook_ptokenIs.getD 135 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_136 : musebook_ptokenIs.getD 136 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_137 : musebook_ptokenIs.getD 137 .bad = .load 8 8 4 0x28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_138 : musebook_ptokenIs.getD 138 .bad = .load 8 0 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_139 : musebook_ptokenIs.getD 139 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_140 : musebook_ptokenIs.getD 140 .bad = .load 8 0 4 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_141 : musebook_ptokenIs.getD 141 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_142 : musebook_ptokenIs.getD 142 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_143 : musebook_ptokenIs.getD 143 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_144 : musebook_ptokenIs.getD 144 .bad = .load 8 0 4 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_145 : musebook_ptokenIs.getD 145 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_146 : musebook_ptokenIs.getD 146 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_147 : musebook_ptokenIs.getD 147 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_148 : musebook_ptokenIs.getD 148 .bad = .load 8 0 4 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_149 : musebook_ptokenIs.getD 149 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_150 : musebook_ptokenIs.getD 150 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_151 : musebook_ptokenIs.getD 151 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_152 : musebook_ptokenIs.getD 152 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_153 : musebook_ptokenIs.getD 153 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_154 : musebook_ptokenIs.getD 154 .bad = .load 8 0 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_155 : musebook_ptokenIs.getD 155 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_156 : musebook_ptokenIs.getD 156 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_157 : musebook_ptokenIs.getD 157 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_158 : musebook_ptokenIs.getD 158 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_159 : musebook_ptokenIs.getD 159 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_160 : musebook_ptokenIs.getD 160 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_161 : musebook_ptokenIs.getD 161 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_162 : musebook_ptokenIs.getD 162 .bad = .load 8 8 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_163 : musebook_ptokenIs.getD 163 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_164 : musebook_ptokenIs.getD 164 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_165 : musebook_ptokenIs.getD 165 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_166 : musebook_ptokenIs.getD 166 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_167 : musebook_ptokenIs.getD 167 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_168 : musebook_ptokenIs.getD 168 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_169 : musebook_ptokenIs.getD 169 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_170 : musebook_ptokenIs.getD 170 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_171 : musebook_ptokenIs.getD 171 .bad = .load 8 0 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_172 : musebook_ptokenIs.getD 172 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_173 : musebook_ptokenIs.getD 173 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_174 : musebook_ptokenIs.getD 174 .bad = .load 8 8 4 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_175 : musebook_ptokenIs.getD 175 .bad = .jmp true 0x10 8 (.imm 0x48) 179 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_176 : musebook_ptokenIs.getD 176 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_177 : musebook_ptokenIs.getD 177 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_178 : musebook_ptokenIs.getD 178 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_179 : musebook_ptokenIs.getD 179 .bad = .load 8 8 4 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_180 : musebook_ptokenIs.getD 180 .bad = .load 8 0 3 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_181 : musebook_ptokenIs.getD 181 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_182 : musebook_ptokenIs.getD 182 .bad = .load 8 0 4 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_183 : musebook_ptokenIs.getD 183 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_184 : musebook_ptokenIs.getD 184 .bad = .load 8 0 3 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_185 : musebook_ptokenIs.getD 185 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_186 : musebook_ptokenIs.getD 186 .bad = .load 8 0 4 0x88 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_187 : musebook_ptokenIs.getD 187 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_188 : musebook_ptokenIs.getD 188 .bad = .load 8 0 3 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_189 : musebook_ptokenIs.getD 189 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_190 : musebook_ptokenIs.getD 190 .bad = .load 8 0 4 0x90 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_191 : musebook_ptokenIs.getD 191 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_192 : musebook_ptokenIs.getD 192 .bad = .load 8 0 3 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_193 : musebook_ptokenIs.getD 193 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_194 : musebook_ptokenIs.getD 194 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_195 : musebook_ptokenIs.getD 195 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_196 : musebook_ptokenIs.getD 196 .bad = .load 8 0 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_197 : musebook_ptokenIs.getD 197 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_198 : musebook_ptokenIs.getD 198 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_199 : musebook_ptokenIs.getD 199 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_200 : musebook_ptokenIs.getD 200 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_201 : musebook_ptokenIs.getD 201 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_202 : musebook_ptokenIs.getD 202 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_203 : musebook_ptokenIs.getD 203 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_204 : musebook_ptokenIs.getD 204 .bad = .load 8 8 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_205 : musebook_ptokenIs.getD 205 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_206 : musebook_ptokenIs.getD 206 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_207 : musebook_ptokenIs.getD 207 .bad = .load 8 0 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_208 : musebook_ptokenIs.getD 208 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_209 : musebook_ptokenIs.getD 209 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_210 : musebook_ptokenIs.getD 210 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_211 : musebook_ptokenIs.getD 211 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_212 : musebook_ptokenIs.getD 212 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_213 : musebook_ptokenIs.getD 213 .bad = .load 8 0 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_214 : musebook_ptokenIs.getD 214 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_215 : musebook_ptokenIs.getD 215 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_216 : musebook_ptokenIs.getD 216 .bad = .load 8 8 4 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_217 : musebook_ptokenIs.getD 217 .bad = .load 8 0 1 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_218 : musebook_ptokenIs.getD 218 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_219 : musebook_ptokenIs.getD 219 .bad = .load 8 0 4 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_220 : musebook_ptokenIs.getD 220 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_221 : musebook_ptokenIs.getD 221 .bad = .load 8 0 1 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_222 : musebook_ptokenIs.getD 222 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_223 : musebook_ptokenIs.getD 223 .bad = .load 8 0 4 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_224 : musebook_ptokenIs.getD 224 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_225 : musebook_ptokenIs.getD 225 .bad = .load 8 0 1 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_226 : musebook_ptokenIs.getD 226 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_227 : musebook_ptokenIs.getD 227 .bad = .load 8 0 4 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_228 : musebook_ptokenIs.getD 228 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_229 : musebook_ptokenIs.getD 229 .bad = .load 8 0 1 0x28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_230 : musebook_ptokenIs.getD 230 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_231 : musebook_ptokenIs.getD 231 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_232 : musebook_ptokenIs.getD 232 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_233 : musebook_ptokenIs.getD 233 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_234 : musebook_ptokenIs.getD 234 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_235 : musebook_ptokenIs.getD 235 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_236 : musebook_ptokenIs.getD 236 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_237 : musebook_ptokenIs.getD 237 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_238 : musebook_ptokenIs.getD 238 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_239 : musebook_ptokenIs.getD 239 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_240 : musebook_ptokenIs.getD 240 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_241 : musebook_ptokenIs.getD 241 .bad = .load 8 8 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_242 : musebook_ptokenIs.getD 242 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_243 : musebook_ptokenIs.getD 243 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_244 : musebook_ptokenIs.getD 244 .bad = .load 8 0 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_245 : musebook_ptokenIs.getD 245 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_246 : musebook_ptokenIs.getD 246 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_247 : musebook_ptokenIs.getD 247 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_248 : musebook_ptokenIs.getD 248 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_249 : musebook_ptokenIs.getD 249 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_250 : musebook_ptokenIs.getD 250 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_251 : musebook_ptokenIs.getD 251 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_252 : musebook_ptokenIs.getD 252 .bad = .jmp true 0x10 8 (.imm 0x0) 256 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_253 : musebook_ptokenIs.getD 253 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_254 : musebook_ptokenIs.getD 254 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_255 : musebook_ptokenIs.getD 255 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_256 : musebook_ptokenIs.getD 256 .bad = .load 8 8 4 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_257 : musebook_ptokenIs.getD 257 .bad = .jmp true 0x20 9 (.reg 8) 458 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_258 : musebook_ptokenIs.getD 258 .bad = .load 8 0 1 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_259 : musebook_ptokenIs.getD 259 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_260 : musebook_ptokenIs.getD 260 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_261 : musebook_ptokenIs.getD 261 .bad = .jmp true 0x20 9 (.reg 5) 647 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_262 : musebook_ptokenIs.getD 262 .bad = .alu true 0x10 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_263 : musebook_ptokenIs.getD 263 .bad = .store 8 4 (.reg 8) 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_264 : musebook_ptokenIs.getD 264 .bad = .load 8 8 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_265 : musebook_ptokenIs.getD 265 .bad = .alu true 0x10 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_266 : musebook_ptokenIs.getD 266 .bad = .store 8 1 (.reg 8) 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_267 : musebook_ptokenIs.getD 267 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_268 : musebook_ptokenIs.getD 268 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_269 : musebook_ptokenIs.getD 269 .bad = .load 1 8 3 0x1 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_270 : musebook_ptokenIs.getD 270 .bad = .jmp true 0x10 8 (.imm 0x0) 781 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_271 : musebook_ptokenIs.getD 271 .bad = .load 1 8 1 0xa := by decide +kernel
@[simp high] theorem musebook_ptokenIs_272 : musebook_ptokenIs.getD 272 .bad = .jmp true 0x50 8 (.imm 0x0) 276 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_273 : musebook_ptokenIs.getD 273 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_274 : musebook_ptokenIs.getD 274 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_275 : musebook_ptokenIs.getD 275 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_276 : musebook_ptokenIs.getD 276 .bad = .load 1 8 4 0x2 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_277 : musebook_ptokenIs.getD 277 .bad = .jmp true 0x50 8 (.imm 0x0) 281 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_278 : musebook_ptokenIs.getD 278 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_279 : musebook_ptokenIs.getD 279 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_280 : musebook_ptokenIs.getD 280 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_281 : musebook_ptokenIs.getD 281 .bad = .load 8 8 1 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_282 : musebook_ptokenIs.getD 282 .bad = .load 8 0 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_283 : musebook_ptokenIs.getD 283 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_284 : musebook_ptokenIs.getD 284 .bad = .load 8 0 1 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_285 : musebook_ptokenIs.getD 285 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_286 : musebook_ptokenIs.getD 286 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_287 : musebook_ptokenIs.getD 287 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_288 : musebook_ptokenIs.getD 288 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_289 : musebook_ptokenIs.getD 289 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_290 : musebook_ptokenIs.getD 290 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_291 : musebook_ptokenIs.getD 291 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_292 : musebook_ptokenIs.getD 292 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_293 : musebook_ptokenIs.getD 293 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_294 : musebook_ptokenIs.getD 294 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_295 : musebook_ptokenIs.getD 295 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_296 : musebook_ptokenIs.getD 296 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_297 : musebook_ptokenIs.getD 297 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_298 : musebook_ptokenIs.getD 298 .bad = .load 8 0 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_299 : musebook_ptokenIs.getD 299 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_300 : musebook_ptokenIs.getD 300 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_301 : musebook_ptokenIs.getD 301 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_302 : musebook_ptokenIs.getD 302 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_303 : musebook_ptokenIs.getD 303 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_304 : musebook_ptokenIs.getD 304 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_305 : musebook_ptokenIs.getD 305 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_306 : musebook_ptokenIs.getD 306 .bad = .load 8 8 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_307 : musebook_ptokenIs.getD 307 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_308 : musebook_ptokenIs.getD 308 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_309 : musebook_ptokenIs.getD 309 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_310 : musebook_ptokenIs.getD 310 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_311 : musebook_ptokenIs.getD 311 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_312 : musebook_ptokenIs.getD 312 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_313 : musebook_ptokenIs.getD 313 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_314 : musebook_ptokenIs.getD 314 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_315 : musebook_ptokenIs.getD 315 .bad = .load 8 0 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_316 : musebook_ptokenIs.getD 316 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_317 : musebook_ptokenIs.getD 317 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_318 : musebook_ptokenIs.getD 318 .bad = .load 8 8 1 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_319 : musebook_ptokenIs.getD 319 .bad = .jmp true 0x10 8 (.imm 0x48) 323 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_320 : musebook_ptokenIs.getD 320 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_321 : musebook_ptokenIs.getD 321 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_322 : musebook_ptokenIs.getD 322 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_323 : musebook_ptokenIs.getD 323 .bad = .load 8 8 4 0x28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_324 : musebook_ptokenIs.getD 324 .bad = .load 8 0 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_325 : musebook_ptokenIs.getD 325 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_326 : musebook_ptokenIs.getD 326 .bad = .load 8 0 4 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_327 : musebook_ptokenIs.getD 327 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_328 : musebook_ptokenIs.getD 328 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_329 : musebook_ptokenIs.getD 329 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_330 : musebook_ptokenIs.getD 330 .bad = .load 8 0 4 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_331 : musebook_ptokenIs.getD 331 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_332 : musebook_ptokenIs.getD 332 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_333 : musebook_ptokenIs.getD 333 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_334 : musebook_ptokenIs.getD 334 .bad = .load 8 0 4 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_335 : musebook_ptokenIs.getD 335 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_336 : musebook_ptokenIs.getD 336 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_337 : musebook_ptokenIs.getD 337 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_338 : musebook_ptokenIs.getD 338 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_339 : musebook_ptokenIs.getD 339 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_340 : musebook_ptokenIs.getD 340 .bad = .load 8 0 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_341 : musebook_ptokenIs.getD 341 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_342 : musebook_ptokenIs.getD 342 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_343 : musebook_ptokenIs.getD 343 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_344 : musebook_ptokenIs.getD 344 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_345 : musebook_ptokenIs.getD 345 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_346 : musebook_ptokenIs.getD 346 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_347 : musebook_ptokenIs.getD 347 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_348 : musebook_ptokenIs.getD 348 .bad = .load 8 8 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_349 : musebook_ptokenIs.getD 349 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_350 : musebook_ptokenIs.getD 350 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_351 : musebook_ptokenIs.getD 351 .bad = .load 8 0 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_352 : musebook_ptokenIs.getD 352 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_353 : musebook_ptokenIs.getD 353 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_354 : musebook_ptokenIs.getD 354 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_355 : musebook_ptokenIs.getD 355 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_356 : musebook_ptokenIs.getD 356 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_357 : musebook_ptokenIs.getD 357 .bad = .load 8 0 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_358 : musebook_ptokenIs.getD 358 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_359 : musebook_ptokenIs.getD 359 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_360 : musebook_ptokenIs.getD 360 .bad = .load 8 8 4 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_361 : musebook_ptokenIs.getD 361 .bad = .jmp true 0x10 8 (.imm 0x48) 365 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_362 : musebook_ptokenIs.getD 362 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_363 : musebook_ptokenIs.getD 363 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_364 : musebook_ptokenIs.getD 364 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_365 : musebook_ptokenIs.getD 365 .bad = .load 8 8 1 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_366 : musebook_ptokenIs.getD 366 .bad = .load 8 0 3 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_367 : musebook_ptokenIs.getD 367 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_368 : musebook_ptokenIs.getD 368 .bad = .load 8 0 1 0x88 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_369 : musebook_ptokenIs.getD 369 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_370 : musebook_ptokenIs.getD 370 .bad = .load 8 0 3 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_371 : musebook_ptokenIs.getD 371 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_372 : musebook_ptokenIs.getD 372 .bad = .load 8 0 1 0x90 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_373 : musebook_ptokenIs.getD 373 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_374 : musebook_ptokenIs.getD 374 .bad = .load 8 0 3 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_375 : musebook_ptokenIs.getD 375 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_376 : musebook_ptokenIs.getD 376 .bad = .load 8 0 1 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_377 : musebook_ptokenIs.getD 377 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_378 : musebook_ptokenIs.getD 378 .bad = .load 8 0 3 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_379 : musebook_ptokenIs.getD 379 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_380 : musebook_ptokenIs.getD 380 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_381 : musebook_ptokenIs.getD 381 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_382 : musebook_ptokenIs.getD 382 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_383 : musebook_ptokenIs.getD 383 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_384 : musebook_ptokenIs.getD 384 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_385 : musebook_ptokenIs.getD 385 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_386 : musebook_ptokenIs.getD 386 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_387 : musebook_ptokenIs.getD 387 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_388 : musebook_ptokenIs.getD 388 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_389 : musebook_ptokenIs.getD 389 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_390 : musebook_ptokenIs.getD 390 .bad = .load 8 8 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_391 : musebook_ptokenIs.getD 391 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_392 : musebook_ptokenIs.getD 392 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_393 : musebook_ptokenIs.getD 393 .bad = .load 8 0 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_394 : musebook_ptokenIs.getD 394 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_395 : musebook_ptokenIs.getD 395 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_396 : musebook_ptokenIs.getD 396 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_397 : musebook_ptokenIs.getD 397 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_398 : musebook_ptokenIs.getD 398 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_399 : musebook_ptokenIs.getD 399 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_400 : musebook_ptokenIs.getD 400 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_401 : musebook_ptokenIs.getD 401 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_402 : musebook_ptokenIs.getD 402 .bad = .load 8 8 1 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_403 : musebook_ptokenIs.getD 403 .bad = .load 8 0 4 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_404 : musebook_ptokenIs.getD 404 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_405 : musebook_ptokenIs.getD 405 .bad = .load 8 0 1 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_406 : musebook_ptokenIs.getD 406 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_407 : musebook_ptokenIs.getD 407 .bad = .load 8 0 4 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_408 : musebook_ptokenIs.getD 408 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_409 : musebook_ptokenIs.getD 409 .bad = .load 8 0 1 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_410 : musebook_ptokenIs.getD 410 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_411 : musebook_ptokenIs.getD 411 .bad = .load 8 0 4 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_412 : musebook_ptokenIs.getD 412 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_413 : musebook_ptokenIs.getD 413 .bad = .load 8 0 1 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_414 : musebook_ptokenIs.getD 414 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_415 : musebook_ptokenIs.getD 415 .bad = .load 8 0 4 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_416 : musebook_ptokenIs.getD 416 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_417 : musebook_ptokenIs.getD 417 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_418 : musebook_ptokenIs.getD 418 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_419 : musebook_ptokenIs.getD 419 .bad = .load 8 0 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_420 : musebook_ptokenIs.getD 420 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_421 : musebook_ptokenIs.getD 421 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_422 : musebook_ptokenIs.getD 422 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_423 : musebook_ptokenIs.getD 423 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_424 : musebook_ptokenIs.getD 424 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_425 : musebook_ptokenIs.getD 425 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_426 : musebook_ptokenIs.getD 426 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_427 : musebook_ptokenIs.getD 427 .bad = .load 8 8 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_428 : musebook_ptokenIs.getD 428 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_429 : musebook_ptokenIs.getD 429 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_430 : musebook_ptokenIs.getD 430 .bad = .load 8 0 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_431 : musebook_ptokenIs.getD 431 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_432 : musebook_ptokenIs.getD 432 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_433 : musebook_ptokenIs.getD 433 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_434 : musebook_ptokenIs.getD 434 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_435 : musebook_ptokenIs.getD 435 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_436 : musebook_ptokenIs.getD 436 .bad = .load 8 0 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_437 : musebook_ptokenIs.getD 437 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_438 : musebook_ptokenIs.getD 438 .bad = .jmp true 0x10 8 (.imm 0x0) 442 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_439 : musebook_ptokenIs.getD 439 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_440 : musebook_ptokenIs.getD 440 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_441 : musebook_ptokenIs.getD 441 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_442 : musebook_ptokenIs.getD 442 .bad = .load 8 8 1 0xa0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_443 : musebook_ptokenIs.getD 443 .bad = .jmp true 0x20 9 (.reg 8) 458 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_444 : musebook_ptokenIs.getD 444 .bad = .load 8 0 4 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_445 : musebook_ptokenIs.getD 445 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_446 : musebook_ptokenIs.getD 446 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_447 : musebook_ptokenIs.getD 447 .bad = .alu true 0x10 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_448 : musebook_ptokenIs.getD 448 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_449 : musebook_ptokenIs.getD 449 .bad = .load 8 8 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_450 : musebook_ptokenIs.getD 450 .bad = .alu true 0x0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_451 : musebook_ptokenIs.getD 451 .bad = .load 8 0 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_452 : musebook_ptokenIs.getD 452 .bad = .jmp true 0x20 0 (.reg 8) 647 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_453 : musebook_ptokenIs.getD 453 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_454 : musebook_ptokenIs.getD 454 .bad = .store 8 1 (.reg 5) 0xa0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_455 : musebook_ptokenIs.getD 455 .bad = .store 8 4 (.reg 8) 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_456 : musebook_ptokenIs.getD 456 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_457 : musebook_ptokenIs.getD 457 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_458 : musebook_ptokenIs.getD 458 .bad = .lddw 0 0x600000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_459 : musebook_ptokenIs.getD 459 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_460 : musebook_ptokenIs.getD 460 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_461 : musebook_ptokenIs.getD 461 .bad = .load 1 8 3 0x1 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_462 : musebook_ptokenIs.getD 462 .bad = .jmp true 0x10 8 (.imm 0x0) 781 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_463 : musebook_ptokenIs.getD 463 .bad = .load 1 8 1 0xa := by decide +kernel
@[simp high] theorem musebook_ptokenIs_464 : musebook_ptokenIs.getD 464 .bad = .jmp true 0x50 8 (.imm 0x0) 468 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_465 : musebook_ptokenIs.getD 465 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_466 : musebook_ptokenIs.getD 466 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_467 : musebook_ptokenIs.getD 467 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_468 : musebook_ptokenIs.getD 468 .bad = .load 1 8 4 0x2 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_469 : musebook_ptokenIs.getD 469 .bad = .jmp true 0x50 8 (.imm 0x0) 473 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_470 : musebook_ptokenIs.getD 470 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_471 : musebook_ptokenIs.getD 471 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_472 : musebook_ptokenIs.getD 472 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_473 : musebook_ptokenIs.getD 473 .bad = .load 8 8 1 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_474 : musebook_ptokenIs.getD 474 .bad = .load 8 0 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_475 : musebook_ptokenIs.getD 475 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_476 : musebook_ptokenIs.getD 476 .bad = .load 8 0 1 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_477 : musebook_ptokenIs.getD 477 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_478 : musebook_ptokenIs.getD 478 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_479 : musebook_ptokenIs.getD 479 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_480 : musebook_ptokenIs.getD 480 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_481 : musebook_ptokenIs.getD 481 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_482 : musebook_ptokenIs.getD 482 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_483 : musebook_ptokenIs.getD 483 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_484 : musebook_ptokenIs.getD 484 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_485 : musebook_ptokenIs.getD 485 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_486 : musebook_ptokenIs.getD 486 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_487 : musebook_ptokenIs.getD 487 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_488 : musebook_ptokenIs.getD 488 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_489 : musebook_ptokenIs.getD 489 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_490 : musebook_ptokenIs.getD 490 .bad = .load 8 0 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_491 : musebook_ptokenIs.getD 491 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_492 : musebook_ptokenIs.getD 492 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_493 : musebook_ptokenIs.getD 493 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_494 : musebook_ptokenIs.getD 494 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_495 : musebook_ptokenIs.getD 495 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_496 : musebook_ptokenIs.getD 496 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_497 : musebook_ptokenIs.getD 497 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_498 : musebook_ptokenIs.getD 498 .bad = .load 8 8 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_499 : musebook_ptokenIs.getD 499 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_500 : musebook_ptokenIs.getD 500 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_501 : musebook_ptokenIs.getD 501 .bad = .load 8 0 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_502 : musebook_ptokenIs.getD 502 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_503 : musebook_ptokenIs.getD 503 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_504 : musebook_ptokenIs.getD 504 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_505 : musebook_ptokenIs.getD 505 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_506 : musebook_ptokenIs.getD 506 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_507 : musebook_ptokenIs.getD 507 .bad = .load 8 0 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_508 : musebook_ptokenIs.getD 508 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_509 : musebook_ptokenIs.getD 509 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_510 : musebook_ptokenIs.getD 510 .bad = .load 8 8 1 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_511 : musebook_ptokenIs.getD 511 .bad = .jmp true 0x10 8 (.imm 0x30) 515 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_512 : musebook_ptokenIs.getD 512 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_513 : musebook_ptokenIs.getD 513 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_514 : musebook_ptokenIs.getD 514 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_515 : musebook_ptokenIs.getD 515 .bad = .load 8 8 4 0x28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_516 : musebook_ptokenIs.getD 516 .bad = .load 8 0 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_517 : musebook_ptokenIs.getD 517 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_518 : musebook_ptokenIs.getD 518 .bad = .load 8 0 4 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_519 : musebook_ptokenIs.getD 519 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_520 : musebook_ptokenIs.getD 520 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_521 : musebook_ptokenIs.getD 521 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_522 : musebook_ptokenIs.getD 522 .bad = .load 8 0 4 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_523 : musebook_ptokenIs.getD 523 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_524 : musebook_ptokenIs.getD 524 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_525 : musebook_ptokenIs.getD 525 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_526 : musebook_ptokenIs.getD 526 .bad = .load 8 0 4 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_527 : musebook_ptokenIs.getD 527 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_528 : musebook_ptokenIs.getD 528 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_529 : musebook_ptokenIs.getD 529 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_530 : musebook_ptokenIs.getD 530 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_531 : musebook_ptokenIs.getD 531 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_532 : musebook_ptokenIs.getD 532 .bad = .load 8 0 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_533 : musebook_ptokenIs.getD 533 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_534 : musebook_ptokenIs.getD 534 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_535 : musebook_ptokenIs.getD 535 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_536 : musebook_ptokenIs.getD 536 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_537 : musebook_ptokenIs.getD 537 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_538 : musebook_ptokenIs.getD 538 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_539 : musebook_ptokenIs.getD 539 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_540 : musebook_ptokenIs.getD 540 .bad = .load 8 8 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_541 : musebook_ptokenIs.getD 541 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_542 : musebook_ptokenIs.getD 542 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_543 : musebook_ptokenIs.getD 543 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_544 : musebook_ptokenIs.getD 544 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_545 : musebook_ptokenIs.getD 545 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_546 : musebook_ptokenIs.getD 546 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_547 : musebook_ptokenIs.getD 547 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_548 : musebook_ptokenIs.getD 548 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_549 : musebook_ptokenIs.getD 549 .bad = .load 8 0 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_550 : musebook_ptokenIs.getD 550 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_551 : musebook_ptokenIs.getD 551 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_552 : musebook_ptokenIs.getD 552 .bad = .load 8 8 4 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_553 : musebook_ptokenIs.getD 553 .bad = .jmp true 0x10 8 (.imm 0x48) 557 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_554 : musebook_ptokenIs.getD 554 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_555 : musebook_ptokenIs.getD 555 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_556 : musebook_ptokenIs.getD 556 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_557 : musebook_ptokenIs.getD 557 .bad = .load 8 8 1 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_558 : musebook_ptokenIs.getD 558 .bad = .load 8 0 3 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_559 : musebook_ptokenIs.getD 559 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_560 : musebook_ptokenIs.getD 560 .bad = .load 8 0 1 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_561 : musebook_ptokenIs.getD 561 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_562 : musebook_ptokenIs.getD 562 .bad = .load 8 0 3 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_563 : musebook_ptokenIs.getD 563 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_564 : musebook_ptokenIs.getD 564 .bad = .load 8 0 1 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_565 : musebook_ptokenIs.getD 565 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_566 : musebook_ptokenIs.getD 566 .bad = .load 8 0 3 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_567 : musebook_ptokenIs.getD 567 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_568 : musebook_ptokenIs.getD 568 .bad = .load 8 0 1 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_569 : musebook_ptokenIs.getD 569 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_570 : musebook_ptokenIs.getD 570 .bad = .load 8 0 3 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_571 : musebook_ptokenIs.getD 571 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_572 : musebook_ptokenIs.getD 572 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_573 : musebook_ptokenIs.getD 573 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_574 : musebook_ptokenIs.getD 574 .bad = .load 8 0 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_575 : musebook_ptokenIs.getD 575 .bad = .load 8 5 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_576 : musebook_ptokenIs.getD 576 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_577 : musebook_ptokenIs.getD 577 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_578 : musebook_ptokenIs.getD 578 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_579 : musebook_ptokenIs.getD 579 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_580 : musebook_ptokenIs.getD 580 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_581 : musebook_ptokenIs.getD 581 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_582 : musebook_ptokenIs.getD 582 .bad = .load 8 8 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_583 : musebook_ptokenIs.getD 583 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_584 : musebook_ptokenIs.getD 584 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_585 : musebook_ptokenIs.getD 585 .bad = .load 8 0 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_586 : musebook_ptokenIs.getD 586 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_587 : musebook_ptokenIs.getD 587 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_588 : musebook_ptokenIs.getD 588 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_589 : musebook_ptokenIs.getD 589 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_590 : musebook_ptokenIs.getD 590 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_591 : musebook_ptokenIs.getD 591 .bad = .load 8 0 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_592 : musebook_ptokenIs.getD 592 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_593 : musebook_ptokenIs.getD 593 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_594 : musebook_ptokenIs.getD 594 .bad = .load 8 8 4 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_595 : musebook_ptokenIs.getD 595 .bad = .load 8 0 1 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_596 : musebook_ptokenIs.getD 596 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_597 : musebook_ptokenIs.getD 597 .bad = .load 8 0 4 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_598 : musebook_ptokenIs.getD 598 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_599 : musebook_ptokenIs.getD 599 .bad = .load 8 0 1 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_600 : musebook_ptokenIs.getD 600 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_601 : musebook_ptokenIs.getD 601 .bad = .load 8 0 4 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_602 : musebook_ptokenIs.getD 602 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_603 : musebook_ptokenIs.getD 603 .bad = .load 8 0 1 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_604 : musebook_ptokenIs.getD 604 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_605 : musebook_ptokenIs.getD 605 .bad = .load 8 0 4 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_606 : musebook_ptokenIs.getD 606 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_607 : musebook_ptokenIs.getD 607 .bad = .load 8 0 1 0x28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_608 : musebook_ptokenIs.getD 608 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_609 : musebook_ptokenIs.getD 609 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_610 : musebook_ptokenIs.getD 610 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_611 : musebook_ptokenIs.getD 611 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_612 : musebook_ptokenIs.getD 612 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_613 : musebook_ptokenIs.getD 613 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_614 : musebook_ptokenIs.getD 614 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_615 : musebook_ptokenIs.getD 615 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_616 : musebook_ptokenIs.getD 616 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_617 : musebook_ptokenIs.getD 617 .bad = .alu true 0x40 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_618 : musebook_ptokenIs.getD 618 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_619 : musebook_ptokenIs.getD 619 .bad = .load 8 8 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_620 : musebook_ptokenIs.getD 620 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_621 : musebook_ptokenIs.getD 621 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_622 : musebook_ptokenIs.getD 622 .bad = .load 8 0 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_623 : musebook_ptokenIs.getD 623 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_624 : musebook_ptokenIs.getD 624 .bad = .alu true 0xa0 0 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_625 : musebook_ptokenIs.getD 625 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_626 : musebook_ptokenIs.getD 626 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_627 : musebook_ptokenIs.getD 627 .bad = .alu true 0x40 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_628 : musebook_ptokenIs.getD 628 .bad = .load 8 0 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_629 : musebook_ptokenIs.getD 629 .bad = .alu true 0x40 8 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_630 : musebook_ptokenIs.getD 630 .bad = .jmp true 0x10 8 (.imm 0x0) 634 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_631 : musebook_ptokenIs.getD 631 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_632 : musebook_ptokenIs.getD 632 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_633 : musebook_ptokenIs.getD 633 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_634 : musebook_ptokenIs.getD 634 .bad = .load 8 8 1 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_635 : musebook_ptokenIs.getD 635 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_636 : musebook_ptokenIs.getD 636 .bad = .alu true 0x0 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_637 : musebook_ptokenIs.getD 637 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_638 : musebook_ptokenIs.getD 638 .bad = .alu true 0xb0 5 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_639 : musebook_ptokenIs.getD 639 .bad = .jmp true 0x20 8 (.reg 5) 647 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_640 : musebook_ptokenIs.getD 640 .bad = .load 8 8 4 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_641 : musebook_ptokenIs.getD 641 .bad = .alu true 0x0 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_642 : musebook_ptokenIs.getD 642 .bad = .jmp true 0x20 8 (.reg 9) 647 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_643 : musebook_ptokenIs.getD 643 .bad = .store 8 1 (.reg 5) 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_644 : musebook_ptokenIs.getD 644 .bad = .store 8 4 (.reg 9) 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_645 : musebook_ptokenIs.getD 645 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_646 : musebook_ptokenIs.getD 646 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_647 : musebook_ptokenIs.getD 647 .bad = .lddw 0 0x1800000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_648 : musebook_ptokenIs.getD 648 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_649 : musebook_ptokenIs.getD 649 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_650 : musebook_ptokenIs.getD 650 .bad = .load 1 8 1 0x9 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_651 : musebook_ptokenIs.getD 651 .bad = .jmp true 0x10 8 (.imm 0x0) 781 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_652 : musebook_ptokenIs.getD 652 .bad = .load 1 8 1 0xa := by decide +kernel
@[simp high] theorem musebook_ptokenIs_653 : musebook_ptokenIs.getD 653 .bad = .jmp true 0x50 8 (.imm 0x0) 657 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_654 : musebook_ptokenIs.getD 654 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_655 : musebook_ptokenIs.getD 655 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_656 : musebook_ptokenIs.getD 656 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_657 : musebook_ptokenIs.getD 657 .bad = .load 8 8 1 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_658 : musebook_ptokenIs.getD 658 .bad = .load 8 9 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_659 : musebook_ptokenIs.getD 659 .bad = .load 8 0 1 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_660 : musebook_ptokenIs.getD 660 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_661 : musebook_ptokenIs.getD 661 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_662 : musebook_ptokenIs.getD 662 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_663 : musebook_ptokenIs.getD 663 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_664 : musebook_ptokenIs.getD 664 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_665 : musebook_ptokenIs.getD 665 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_666 : musebook_ptokenIs.getD 666 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_667 : musebook_ptokenIs.getD 667 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_668 : musebook_ptokenIs.getD 668 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_669 : musebook_ptokenIs.getD 669 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_670 : musebook_ptokenIs.getD 670 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_671 : musebook_ptokenIs.getD 671 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_672 : musebook_ptokenIs.getD 672 .bad = .load 8 9 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_673 : musebook_ptokenIs.getD 673 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_674 : musebook_ptokenIs.getD 674 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_675 : musebook_ptokenIs.getD 675 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_676 : musebook_ptokenIs.getD 676 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_677 : musebook_ptokenIs.getD 677 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_678 : musebook_ptokenIs.getD 678 .bad = .load 8 9 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_679 : musebook_ptokenIs.getD 679 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_680 : musebook_ptokenIs.getD 680 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_681 : musebook_ptokenIs.getD 681 .bad = .load 8 8 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_682 : musebook_ptokenIs.getD 682 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_683 : musebook_ptokenIs.getD 683 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_684 : musebook_ptokenIs.getD 684 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_685 : musebook_ptokenIs.getD 685 .bad = .load 8 8 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_686 : musebook_ptokenIs.getD 686 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_687 : musebook_ptokenIs.getD 687 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_688 : musebook_ptokenIs.getD 688 .bad = .load 8 8 1 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_689 : musebook_ptokenIs.getD 689 .bad = .jmp true 0x10 8 (.imm 0x48) 693 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_690 : musebook_ptokenIs.getD 690 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_691 : musebook_ptokenIs.getD 691 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_692 : musebook_ptokenIs.getD 692 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_693 : musebook_ptokenIs.getD 693 .bad = .load 8 8 1 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_694 : musebook_ptokenIs.getD 694 .bad = .load 8 9 1 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_695 : musebook_ptokenIs.getD 695 .bad = .load 8 0 1 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_696 : musebook_ptokenIs.getD 696 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_697 : musebook_ptokenIs.getD 697 .bad = .load 8 0 1 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_698 : musebook_ptokenIs.getD 698 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_699 : musebook_ptokenIs.getD 699 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_700 : musebook_ptokenIs.getD 700 .bad = .load 8 9 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_701 : musebook_ptokenIs.getD 701 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_702 : musebook_ptokenIs.getD 702 .bad = .alu true 0x40 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_703 : musebook_ptokenIs.getD 703 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_704 : musebook_ptokenIs.getD 704 .bad = .jmp true 0x50 8 (.imm 0x0) 837 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_705 : musebook_ptokenIs.getD 705 .bad = .load 8 8 4 0x28 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_706 : musebook_ptokenIs.getD 706 .bad = .load 8 9 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_707 : musebook_ptokenIs.getD 707 .bad = .load 8 0 4 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_708 : musebook_ptokenIs.getD 708 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_709 : musebook_ptokenIs.getD 709 .bad = .load 8 0 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_710 : musebook_ptokenIs.getD 710 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_711 : musebook_ptokenIs.getD 711 .bad = .load 8 0 4 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_712 : musebook_ptokenIs.getD 712 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_713 : musebook_ptokenIs.getD 713 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_714 : musebook_ptokenIs.getD 714 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_715 : musebook_ptokenIs.getD 715 .bad = .load 8 0 4 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_716 : musebook_ptokenIs.getD 716 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_717 : musebook_ptokenIs.getD 717 .bad = .load 8 0 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_718 : musebook_ptokenIs.getD 718 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_719 : musebook_ptokenIs.getD 719 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_720 : musebook_ptokenIs.getD 720 .bad = .load 8 9 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_721 : musebook_ptokenIs.getD 721 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_722 : musebook_ptokenIs.getD 722 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_723 : musebook_ptokenIs.getD 723 .bad = .alu true 0xb0 0 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_724 : musebook_ptokenIs.getD 724 .bad = .alu true 0x40 0 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_725 : musebook_ptokenIs.getD 725 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_726 : musebook_ptokenIs.getD 726 .bad = .load 8 9 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_727 : musebook_ptokenIs.getD 727 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_728 : musebook_ptokenIs.getD 728 .bad = .alu true 0xa0 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_729 : musebook_ptokenIs.getD 729 .bad = .load 8 8 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_730 : musebook_ptokenIs.getD 730 .bad = .load 8 5 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_731 : musebook_ptokenIs.getD 731 .bad = .alu true 0xa0 8 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_732 : musebook_ptokenIs.getD 732 .bad = .alu true 0x40 9 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_733 : musebook_ptokenIs.getD 733 .bad = .load 8 8 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_734 : musebook_ptokenIs.getD 734 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_735 : musebook_ptokenIs.getD 735 .bad = .jmp true 0x50 8 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_736 : musebook_ptokenIs.getD 736 .bad = .load 8 8 4 0x50 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_737 : musebook_ptokenIs.getD 737 .bad = .jmp true 0x10 8 (.imm 0x30) 741 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_738 : musebook_ptokenIs.getD 738 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_739 : musebook_ptokenIs.getD 739 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_740 : musebook_ptokenIs.getD 740 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_741 : musebook_ptokenIs.getD 741 .bad = .load 8 8 4 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_742 : musebook_ptokenIs.getD 742 .bad = .load 8 9 4 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_743 : musebook_ptokenIs.getD 743 .bad = .load 8 0 4 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_744 : musebook_ptokenIs.getD 744 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_745 : musebook_ptokenIs.getD 745 .bad = .load 8 0 4 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_746 : musebook_ptokenIs.getD 746 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_747 : musebook_ptokenIs.getD 747 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_748 : musebook_ptokenIs.getD 748 .bad = .load 8 9 10 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_749 : musebook_ptokenIs.getD 749 .bad = .load 8 5 10 0xffffffffffffffd8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_750 : musebook_ptokenIs.getD 750 .bad = .alu true 0x40 9 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_751 : musebook_ptokenIs.getD 751 .bad = .alu true 0x40 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_752 : musebook_ptokenIs.getD 752 .bad = .jmp true 0x10 8 (.imm 0x0) 778 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_753 : musebook_ptokenIs.getD 753 .bad = .load 8 8 4 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_754 : musebook_ptokenIs.getD 754 .bad = .load 8 9 4 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_755 : musebook_ptokenIs.getD 755 .bad = .load 8 0 4 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_756 : musebook_ptokenIs.getD 756 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_757 : musebook_ptokenIs.getD 757 .bad = .load 8 0 4 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_758 : musebook_ptokenIs.getD 758 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_759 : musebook_ptokenIs.getD 759 .bad = .store 8 1 (.reg 8) 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_760 : musebook_ptokenIs.getD 760 .bad = .store 8 1 (.reg 9) 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_761 : musebook_ptokenIs.getD 761 .bad = .load 8 5 10 0xfffffffffffffff8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_762 : musebook_ptokenIs.getD 762 .bad = .store 8 1 (.reg 5) 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_763 : musebook_ptokenIs.getD 763 .bad = .load 8 5 10 0xffffffffffffffe8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_764 : musebook_ptokenIs.getD 764 .bad = .store 8 1 (.reg 5) 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_765 : musebook_ptokenIs.getD 765 .bad = .load 8 8 3 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_766 : musebook_ptokenIs.getD 766 .bad = .load 8 9 3 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_767 : musebook_ptokenIs.getD 767 .bad = .load 8 0 3 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_768 : musebook_ptokenIs.getD 768 .bad = .store 8 10 (.reg 0) 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_769 : musebook_ptokenIs.getD 769 .bad = .load 8 3 3 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_770 : musebook_ptokenIs.getD 770 .bad = .store 8 1 (.reg 8) 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_771 : musebook_ptokenIs.getD 771 .bad = .store 8 1 (.reg 9) 0x88 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_772 : musebook_ptokenIs.getD 772 .bad = .load 8 5 10 0xffffffffffffffd0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_773 : musebook_ptokenIs.getD 773 .bad = .store 8 1 (.reg 5) 0x90 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_774 : musebook_ptokenIs.getD 774 .bad = .store 8 1 (.reg 3) 0x98 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_775 : musebook_ptokenIs.getD 775 .bad = .store 8 1 (.imm 0x0) 0xa0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_776 : musebook_ptokenIs.getD 776 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_777 : musebook_ptokenIs.getD 777 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_778 : musebook_ptokenIs.getD 778 .bad = .lddw 0 0xa00000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_779 : musebook_ptokenIs.getD 779 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_780 : musebook_ptokenIs.getD 780 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_781 : musebook_ptokenIs.getD 781 .bad = .lddw 0 0x800000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_782 : musebook_ptokenIs.getD 782 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_783 : musebook_ptokenIs.getD 783 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_784 : musebook_ptokenIs.getD 784 .bad = .jmp true 0x30 2 (.imm 0x2) 788 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_785 : musebook_ptokenIs.getD 785 .bad = .lddw 1 0x300000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_786 : musebook_ptokenIs.getD 786 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_787 : musebook_ptokenIs.getD 787 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_788 : musebook_ptokenIs.getD 788 .bad = .load 1 2 1 0x9 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_789 : musebook_ptokenIs.getD 789 .bad = .jmp true 0x50 2 (.imm 0x0) 793 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_790 : musebook_ptokenIs.getD 790 .bad = .lddw 1 0x800000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_791 : musebook_ptokenIs.getD 791 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_792 : musebook_ptokenIs.getD 792 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_793 : musebook_ptokenIs.getD 793 .bad = .load 1 2 1 0xa := by decide +kernel
@[simp high] theorem musebook_ptokenIs_794 : musebook_ptokenIs.getD 794 .bad = .jmp true 0x50 2 (.imm 0x0) 798 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_795 : musebook_ptokenIs.getD 795 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_796 : musebook_ptokenIs.getD 796 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_797 : musebook_ptokenIs.getD 797 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_798 : musebook_ptokenIs.getD 798 .bad = .load 1 2 4 0x1 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_799 : musebook_ptokenIs.getD 799 .bad = .jmp true 0x50 2 (.imm 0x0) 803 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_800 : musebook_ptokenIs.getD 800 .bad = .lddw 1 0x800000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_801 : musebook_ptokenIs.getD 801 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_802 : musebook_ptokenIs.getD 802 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_803 : musebook_ptokenIs.getD 803 .bad = .load 8 2 1 0x30 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_804 : musebook_ptokenIs.getD 804 .bad = .load 8 3 7 0x0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_805 : musebook_ptokenIs.getD 805 .bad = .load 8 8 1 0x38 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_806 : musebook_ptokenIs.getD 806 .bad = .load 8 9 7 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_807 : musebook_ptokenIs.getD 807 .bad = .load 8 0 1 0x40 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_808 : musebook_ptokenIs.getD 808 .bad = .store 8 10 (.reg 0) 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_809 : musebook_ptokenIs.getD 809 .bad = .load 8 0 7 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_810 : musebook_ptokenIs.getD 810 .bad = .store 8 10 (.reg 0) 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_811 : musebook_ptokenIs.getD 811 .bad = .load 8 0 1 0x48 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_812 : musebook_ptokenIs.getD 812 .bad = .store 8 10 (.reg 0) 0xfffffffffffffff0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_813 : musebook_ptokenIs.getD 813 .bad = .load 8 7 7 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_814 : musebook_ptokenIs.getD 814 .bad = .alu true 0xa0 2 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_815 : musebook_ptokenIs.getD 815 .bad = .alu true 0xa0 8 (.reg 9) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_816 : musebook_ptokenIs.getD 816 .bad = .alu true 0x40 2 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_817 : musebook_ptokenIs.getD 817 .bad = .load 8 3 10 0xffffffffffffffc8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_818 : musebook_ptokenIs.getD 818 .bad = .load 8 5 10 0xffffffffffffffe0 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_819 : musebook_ptokenIs.getD 819 .bad = .alu true 0xa0 3 (.reg 5) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_820 : musebook_ptokenIs.getD 820 .bad = .alu true 0xa0 7 (.reg 0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_821 : musebook_ptokenIs.getD 821 .bad = .alu true 0x40 3 (.reg 7) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_822 : musebook_ptokenIs.getD 822 .bad = .alu true 0x40 2 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_823 : musebook_ptokenIs.getD 823 .bad = .jmp true 0x50 2 (.imm 0x0) 853 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_824 : musebook_ptokenIs.getD 824 .bad = .load 8 2 1 0x58 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_825 : musebook_ptokenIs.getD 825 .bad = .jmp true 0x10 2 (.imm 0x30) 829 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_826 : musebook_ptokenIs.getD 826 .bad = .lddw 1 0x400000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_827 : musebook_ptokenIs.getD 827 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_828 : musebook_ptokenIs.getD 828 .bad = .ja 856 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_829 : musebook_ptokenIs.getD 829 .bad = .load 8 2 1 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_830 : musebook_ptokenIs.getD 830 .bad = .load 8 3 1 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_831 : musebook_ptokenIs.getD 831 .bad = .load 8 7 1 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_832 : musebook_ptokenIs.getD 832 .bad = .load 8 8 1 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_833 : musebook_ptokenIs.getD 833 .bad = .alu true 0x40 2 (.reg 3) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_834 : musebook_ptokenIs.getD 834 .bad = .alu true 0x40 7 (.reg 8) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_835 : musebook_ptokenIs.getD 835 .bad = .alu true 0x40 2 (.reg 7) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_836 : musebook_ptokenIs.getD 836 .bad = .jmp true 0x10 2 (.imm 0x0) 840 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_837 : musebook_ptokenIs.getD 837 .bad = .lddw 0 0x900000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_838 : musebook_ptokenIs.getD 838 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_839 : musebook_ptokenIs.getD 839 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_840 : musebook_ptokenIs.getD 840 .bad = .load 1 2 6 0x9 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_841 : musebook_ptokenIs.getD 841 .bad = .load 8 3 4 0x8 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_842 : musebook_ptokenIs.getD 842 .bad = .load 8 6 4 0x10 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_843 : musebook_ptokenIs.getD 843 .bad = .load 8 7 4 0x18 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_844 : musebook_ptokenIs.getD 844 .bad = .load 8 4 4 0x20 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_845 : musebook_ptokenIs.getD 845 .bad = .store 8 1 (.reg 3) 0x60 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_846 : musebook_ptokenIs.getD 846 .bad = .store 8 1 (.reg 6) 0x68 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_847 : musebook_ptokenIs.getD 847 .bad = .store 8 1 (.reg 7) 0x70 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_848 : musebook_ptokenIs.getD 848 .bad = .store 8 1 (.reg 4) 0x78 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_849 : musebook_ptokenIs.getD 849 .bad = .store 8 1 (.imm 0x0) 0x80 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_850 : musebook_ptokenIs.getD 850 .bad = .store 8 1 (.reg 2) 0x88 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_851 : musebook_ptokenIs.getD 851 .bad = .alu true 0xb0 0 (.imm 0x0) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_852 : musebook_ptokenIs.getD 852 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_853 : musebook_ptokenIs.getD 853 .bad = .lddw 0 0x1200000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_854 : musebook_ptokenIs.getD 854 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_855 : musebook_ptokenIs.getD 855 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_856 : musebook_ptokenIs.getD 856 .bad = .alu true 0xb0 0 (.reg 1) := by decide +kernel
@[simp high] theorem musebook_ptokenIs_857 : musebook_ptokenIs.getD 857 .bad = .exit := by decide +kernel
@[simp high] theorem musebook_ptokenIs_858 : musebook_ptokenIs.getD 858 .bad = .lddw 0 0xb00000000 := by decide +kernel
@[simp high] theorem musebook_ptokenIs_859 : musebook_ptokenIs.getD 859 .bad = .bad := by decide +kernel
@[simp high] theorem musebook_ptokenIs_860 : musebook_ptokenIs.getD 860 .bad = .exit := by decide +kernel

end Spec.Built
