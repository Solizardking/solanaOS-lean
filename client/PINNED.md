# Pinned reference — lean-solana-client

[Solizardking/lean-solana-client](https://github.com/Solizardking/lean-solana-client) — the pure-Lean Solana client with its own Lean ⇒ x86-64 compiler (`lsc`) — is integrated here as a **pinned reference**: `fetch.sh` (this directory) clones it into `client/.deps/lean-solana-client` (gitignored) and checks out exactly the commit below; `scripts/build-client.sh` builds it as its own Lake package. See [docs/CLIENT.md](../docs/CLIENT.md).

| Repo | Pin | Date | Why this pin |
| --- | --- | --- | --- |
| [Solizardking/lean-solana-client](https://github.com/Solizardking/lean-solana-client) | `415781b6d9ecd6003899b6d1b5a636713e830a7c` | 2026-11-29 19:36 UTC | `master` head on 2026-12-02: P0–P2 done (lsc, futex IPC, SIMD crypto, QUIC + TLS 1.3, TPU client, Lean-signed transfer landed), gossip v1, voting slice 1, five PoCs. Toolchain `leanprover/lean4:v4.36.0` (same as the root), zero Lake dependencies, MIT. |

**Access note.** The upstream repo is private as of 2026-12-02, so `fetch.sh` needs credentials that can read it. Nothing from it is copied into this repository. If it is made public, the pin can be vendored as a `git subtree` under `client/` instead — see docs/CLIENT.md.

Bump the pin only with `scripts/build-client.sh --smoke` re-run green, and say in the PR what changed upstream.
