// SolanaOS live programs — which program answers on which cluster.
// Devnet IDs are the addresses the programs deploy to (solana-os-lean-programs/LAUNCH.md); each page checks on load that the
// account exists and is executable, and says "not deployed yet" otherwise. Mainnet stays disabled until launch:
// fill these in only after the mainnet deploys are signed (solana-os-lean-programs/LAUNCH.md), then flip `enabled`.
export const CLUSTERS = {
  devnet: {
    label: "Devnet",
    enabled: true,
    rpc: "https://api.devnet.solana.com",
    explorer: (kind, id) => `https://explorer.solana.com/${kind}/${id}?cluster=devnet`,
    programs: {
      airdrop: "2M7MNS3m1gvc5ESmZQivM2MML9vzkDL16hg54zv8owR9",
      ptoken: "3ydob2yMN92J7yQ3vLkXu2SULCZ3BiQVjPYvP2Kfu3Vy",
    },
  },
  mainnet: {
    label: "Mainnet — coming at launch",
    enabled: false,
    rpc: "https://api.mainnet-beta.solana.com",
    explorer: (kind, id) => `https://explorer.solana.com/${kind}/${id}`,
    programs: { airdrop: null, ptoken: null },
  },
};

// sha256 of each program's ELF, the exact bytes the single top-level theorem covers (solana-os-lean-programs/BUILD-HASHES).
export const BUILDS = {
  airdrop: { file: "solanaos_airdrop.so", sha256: "f9582972e31c12d327a5b594e82a478bceb5adc8f88d0aadf7f1256da19d409d" },
  ptoken: { file: "solanaos_ptoken.so", sha256: "36a21be7e2be37e7aa536006202aa3d0e31042d6672a2ad61348a0e5a35f4b0b" },
};
