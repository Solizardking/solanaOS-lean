# client/ — lean-solana-client, pinned

[Solizardking/lean-solana-client](https://github.com/Solizardking/lean-solana-client) is the pure-Lean Solana client with its own Lean ⇒ x86-64 compiler (`lsc`), futex IPC, SIMD crypto, QUIC + TLS 1.3, a TPU client that landed Lean-signed transfers, a gossip spy node and the Tower-era voting slice. This repo integrates it as a **pinned reference** — the same pattern as the `jit/` and `lattices/` tracks — so the client and the SVM model it is growing toward share one build entry point and one CI.

## Provenance

| | |
| --- | --- |
| Upstream | https://github.com/Solizardking/lean-solana-client (**private** as of 2026-12-02) |
| Branch | `master` |
| Pinned commit | `415781b6d9ecd6003899b6d1b5a636713e830a7c` (2026-11-29 19:36 UTC — "perps PoC web: wire live Imperial + Phoenix market data into the paper desk") |
| Recorded in | [client/PINNED.md](../client/PINNED.md), enforced by [client/fetch.sh](../client/fetch.sh) (fails on a pin mismatch) |
| Toolchain | `leanprover/lean4:v4.36.0` — identical to the root `lean-toolchain` |
| External Lake deps | none (the client's `lake-manifest.json` has no packages) |

## Build

```bash
scripts/build-client.sh           # fetch the pin into client/.deps/, lake build  ->  lsc
scripts/build-client.sh --smoke   # + compile and run the SHA-2 FIPS / sweep / AVX2 suite with lsc
```

Fetching needs read access to the private upstream (e.g. `gh auth login`). The script warns if the two `lean-toolchain` files ever diverge (elan would then use the client's own pin inside its checkout). Everything in the client's README works from inside `client/.deps/lean-solana-client/` — the gossip client, the TPU sender, the live demo.

In CI the `client` job builds the pin when the repo has a `LEAN_SOLANA_CLIENT_TOKEN` secret with read access; without it the job is skipped with a notice instead of failing.

## Why not a `require`, and why not vendored (yet)

- **The root stays dependency-free.** The root `lake-manifest.json` keeps zero packages, so a bare `lake build` never touches the network and never builds the client.
- **Module names would collide.** Both packages define a `Poc` library (the client's five original PoCs; this repo's nine-app library grew out of them). A `require` would put two `Poc.*` namespaces on one search path.
- **Different build products.** The client's default target is the `lsc` compiler; its real outputs are static ELFs `lsc` emits from `prog/` — not Lean libraries anything here imports.
- **Visibility.** This repo is public and the client repo is private, so its source is not copied in. If the client is made public, the pin can be vendored in place with
  `git subtree add --prefix=client/lean-solana-client https://github.com/Solizardking/lean-solana-client 415781b6d9ecd6003899b6d1b5a636713e830a7c --squash`
  and `fetch.sh` retired.

## Updating the pin

Change `SHA` in `client/fetch.sh` and the table in `client/PINNED.md`, re-run `scripts/build-client.sh --smoke`, and say in the PR what changed upstream.

## How the two halves relate

The client is a working node *without* an executor: its own roadmap marks Phase 4 (replay, the SVM, the accounts DB) as pending. This repo's `Sbpf` library is that missing piece, built proof-first: the ALU64 semantics, the memory-region model and the differential oracle against `solana-sbpf` are the first slices of the VM the client will eventually call.
