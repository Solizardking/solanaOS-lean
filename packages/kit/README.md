# @musebook/solanaos-kit

The SolanaOS kit, by Musebook (mascot: Clawd). It's a set of [Solana Kit](https://github.com/anza-xyz/kit) plugins, built the same way as [anza-xyz/kit-plugins](https://github.com/anza-xyz/kit-plugins), that put Lean formal verification next to an ordinary Kit client. It's one of the first Kit plugin sets for Lean proofs on Solana.

> Status: 0.1.0, unpublished (`"private": true`). Install it from this repo or from a packed tarball (see [Sandbox install](#sandbox-install)).

**Safe defaults.** Clients are read-only and on devnet unless you say otherwise. Mainnet can only be read. Signing uses only the wallet signer you pass in. The kit never creates, loads or bundles keys. Every send checks the RPC's genesis hash first and refuses mainnet. It never pays an x402 invoice either: a 402 from Musebook infer becomes a `PaymentRequiredError`, and the client moves on to the next endpoint.

## Plugins

| Plugin | Adds | Talks to |
| --- | --- | --- |
| `leanProver()` | `client.prover`: `suggestProof`, `complete`, `listModels`, `verify`, `prove`, `proveStream`, `suggestAndVerify`, `status`, `health` | OpenAI-compatible model chain: `gateway.musebook.trade/v1` → `infer.musebook.trade/v1` → OpenRouter (`OPENROUTER_API_KEY`, `OPENROUTER_MODEL`, default `qwen/qwen4-35b-a3b`). Lean kernel checks go to the [lean-prover](https://github.com/Solizardking/lean-prover) HTTP API (`LEAN_PROVER_URL`, default `https://musebook-prover.fly.dev`, bearer `LEAN_PROVER_TOKEN`) |
| `clef()` | `client.clef`: `proofCheck`, `state`, `ask` (`record: false` by default), `questions`, `ledger`, `ledgerBatch`, `verifyDecision`, `calibration` | Clef at `clef.clawdcompute.us` (`/api/ask`, `/api/ledger`, `/api/state`, …) |
| `leanGossip()` | `client.gossip`: `snapshot`, `parseStatusLine`, `summarizeLog` | lean-solana-client gossip status lines, and a demo server's `/api/gossip` (`LEAN_GOSSIP_URL`) |
| `leanVoteLoop()` | `client.voteLoop.status()`, a read-only version of `vote_loop.py status` | `client.rpc` (`getSlot`, `getBalance`, `getAccountInfo` jsonParsed). The default accounts come from lean-solana-client PR #6 |
| `solanaosLean()` | `client.solanaosLean`: zero-sorry/axiom `scanSource`/`scanFile`, `pinnedClient`, `leanToolchain`, `pocSource` | this repo, through the GitHub contents API (`GITHUB_TOKEN`, since the repo is private) or a local checkout |
| `mainnetSendGuard()` | wraps `sendTransaction(s)` and adds `assertNotMainnet()` | `getGenesisHash` |

`createSolanaOSClient()` puts them all together on `solanaRpcConnection` from `@solana/kit-plugin-rpc`. When you pass a wallet signer, it also adds `signer` from `@solana/kit-plugin-signer`, plus the RPC airdrop, planner and sending executor, with the mainnet guard on top.

`@musebook/solanaos-kit/node` adds `localCheckoutReader`, `scanCheckout` (gives the same result as `scripts/check-sorry.py`), `runSolanaOSTool` (runs `test`, `check-sorry`, `check-axioms`, `build-client`, `fetch-client` or `lake-build`) and `loadEnvFile`. `loadEnvFile` fills in missing env vars from a private file and never prints their values.

## Use

```ts
import { createSolanaOSClient } from '@musebook/solanaos-kit';

const client = createSolanaOSClient(); // devnet, read-only

const s = await client.prover.suggestProof('theorem t : 1 + 1 = 2 := by sorry'); // s.verified === false
const v = await client.prover.verify(s.lean, { original: '...' });            // the Lean kernel decides
const p = await client.clef.proofCheck('<program id>', 'devnet');            // verified-program lookup
const vote = await createSolanaOSClient({ cluster: 'mainnet' }).voteLoop.status(); // reads only
```

Signing on devnet with the user's wallet:

```ts
const client = createSolanaOSClient({ cluster: 'devnet', signer: walletSigner });
await client.sendTransaction(instructions); // genesis hash checked first; mainnet refused
```

Or compose only the plugins you need:

```ts
createClient()
  .use(solanaRpcConnection({ rpcUrl: 'https://api.devnet.solana.com' }))
  .use(leanProver())
  .use(clef())
  .use(leanVoteLoop()); // the type system requires client.rpc first
```

There are seven typed examples in [`examples/`](./examples), and `tsc` checks them in CI.

The strongest verdict this kit ever reports is "formally verified under documented assumptions", and only when the lean-prover verifier says so. Model output is always labelled unverified.

## CLI

```
solanaos-kit status | models [endpoint] | suggest <f.lean> | verify <f.lean> [orig] | prove <f.lean>
solanaos-kit proof-check <program> [--cluster devnet|mainnet] | vote-status [--cluster …] | gossip <log|url> | scan [dir]
```

## Sandbox install

This is for E2B or any Linux box, and it needs no npm publish.

```bash
pnpm pack:sandbox                                 # host: packages/kit/.pack/musebook-solanaos-kit-0.1.0.tgz
scripts/sandbox-install.sh ./musebook-solanaos-kit-0.1.0.tgz   # sandbox: installs to ~/.solanaos-kit + ~/.local/bin/solanaos-kit
scripts/sandbox-install.sh git                    # or build from the repo (needs read access)
```

Pass secrets as sandbox env vars (`OPENROUTER_API_KEY`, `LEAN_PROVER_TOKEN`), or mount an env file and set `SOLANAOS_ENV_FILE`. Nothing secret is baked into the package.

## Develop

```bash
cd packages/kit
pnpm install
pnpm check          # typecheck (src, tests, examples) + unit tests + build
pnpm test:live      # read-only live smoke: gateway models, Clef ledger, model chain, mainnet vote-status read
```

MIT. Built on Anza's `@solana/kit` and `@solana/kit-plugin-*` (MIT). The plugin pattern follows kit-plugins' "Create your own plugins" guide.
