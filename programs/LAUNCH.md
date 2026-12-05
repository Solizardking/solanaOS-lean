# Musebook programs — launch plan

Two programs bring `clawdcompute.us/lean/poc` to life: **Musebook Airdrop** (`airdrop.html`) and **Musebook
p-token** (`ptoken.html`). Both are written in Lean, compiled to sBPF by [lean-svm](https://github.com/aeyakovenko/lean-svm)
through [Lean Solana Kit](https://github.com/MidTermDev/lean-solana-kit) v0.1.0 (Apache-2.0), and each has **one
kernel-checked theorem over every instruction of its exact ELF**. Nothing here has been deployed to mainnet and no
mainnet SOL has been spent: every mainnet step below is for the owner to sign.

| program | page | ELF | sha256 | top-level theorem | launch-ready |
|---|---|---|---|---|---|
| Musebook Airdrop | airdrop.html | 4,208 B | `f9582972…a19d409d` | `Airdrop.Deployed.bytecode_ok` | **NOT launch-ready yet**: source spec, nonzero-exit proof and LiteSVM tests pass; the `refine_auto` bytecode proof and `bytecode_ok` have not finished checking (see Status) |
| Musebook p-token | ptoken.html | 7,224 B | `36a21be7…5f4b0b` | `PToken.Deployed.bytecode_ok` | **NOT launch-ready yet**: same, and `refine_auto` ran out of memory on this 15 GB box (see Status) |
| AMM / swap | amm.html, swap.html | — | — | — | **NOT launch-ready** (no program: needs CPI proofs) |
| Perps | perps.html | — | — | — | **NOT launch-ready** (paper desk, stays simulated) |
| attestations, darkpool, rwa, x402 | — | — | — | — | model only |

Full hashes: `BUILD-HASHES`. Instruction layouts: the doc comments at the top of `Airdrop.lean` and `PToken.lean`.

## Status (honest)

| check | Airdrop | p-token |
|---|---|---|
| Lean source builds, ELF compiled | done | done |
| LiteSVM (Agave) tests | 18/18 pass | 18/18 pass |
| Source spec `entrypoint_ok` + `nz_entry` + conservation corollaries (kernel-checked, `lake build`) | done | done |
| `refine_auto` ELF ⊑ source | running, >50 min, not finished | killed by OOM at ~9 GB; needs a bigger machine or a split |
| `bytecode_ok` joined theorem + `#print axioms` | written, **unchecked** until the line above finishes | same |
| Devnet deploy | blocked on faucet SOL | same |

Do not treat either program as proven or launch-ready until `sh scripts/prove.sh` passes.

## What is proven, per program

`bytecode_ok` (in `Proof/<Program>Deployed.lean`) says: for any run of the build's instruction words
(`Built.musebook_<name>`, decoded from the ELF) that **exits with 0**, the Lean source run on the same input
succeeded, leaves every byte of the input region (all accounts) exactly as the build did, and satisfies
`ProcessDone`: three distinct accounts were parsed, and exactly one instruction ran, with every check it passed and
the **exact** final state (`s' = …`), so nothing else in any account changed. It is the join of:

1. `Spec.Auto.musebook_<name>_refines : Refines Built.musebook_<name> <Program>.entrypoint`, proven by
   `refine_auto` with no proof by hand (`Proof/musebook_<name>.lean`);
2. `<Program>.Spec.entrypoint_ok` (`Musebook/<Program>Spec.lean`): every successful source run;
3. `<Program>.Spec.nz_entry` (`Musebook/<Program>NZ.lean`): no source run fails with code 0.

Corollaries (`Musebook/Conservation.lean`): p-token Transfer conserves `src + dst` and moves exactly the amount;
MintTo raises supply and balance by exactly the amount; Burn lowers both by exactly it; Airdrop Claim moves exactly
the ticket's lamports from the pool to the recipient, conserving their sum.

What each instruction requires (from the `…Done` properties):

* **Airdrop** — Init: distributor + admin signed, distributor owned by the program, 64 bytes, never initialised.
  AddTicket: the stored admin signed; the ticket signed, owned by the program, 80 bytes, never used. Claim: the
  signer is the ticket's recipient; the ticket is the program's, names this distributor, and was unclaimed; exactly
  its amount moves, no underflow or wrap; it is marked claimed (so a second claim is refused).
* **p-token** — InitMint/InitAccount: fresh, program-owned, right size, never initialised (an account needs an
  initialised mint). MintTo: the stored mint authority signed, the account is of this mint, no overflow. Transfer:
  the source's stored owner signed, both accounts of the same mint, no overdraft, no overflow. Burn: the owner
  signed, the account is of this mint, no underflow of balance or supply.

### Assumptions, compared with lean-amm's `bytecode_ok`

| | lean-amm `AmmProofs.Deployed.bytecode_ok` | Musebook `bytecode_ok` (both programs) |
|---|---|---|
| One theorem over every instruction of the exact deployed ELF | yes | yes |
| `sorry` | none | none |
| Axioms (`#print axioms`) | propext, Classical.choice, Quot.sound | not yet audited (`Proof/Audit.lean` is ready to run once the proofs build) |
| `Loaded` (read-only data at 0, stack where lean-svm puts it) | assumed | assumed |
| Input layout (`AmmIx env`) | assumed | **not needed** (parsing facts are conclusions) |
| `CpiSeesContents`, `CpiLensBounded`, `CpiKeepsLens` (the CPI handler) | assumed | **not needed** (no CPI) |
| SPL Token / Token-2022 `TransferChecked`, `MintTo`, `Burn` specs | assumed | **not needed** (own token logic, proven) |
| System program `Allocate` spec | assumed | **not needed** |
| Build ⊑ source proof | hand proof for CPI (`Spec/Amm`) | fully automatic `refine_auto` (generator untrusted; facts kernel-checked) |
| `Apart` loader-layout facts | inside the input-layout hypothesis | only in the conservation corollaries, not in `bytecode_ok` |
| Runs that finish only (compute meter, memory faults outside the model) | yes | yes |
| Trusted base | Lean kernel; `Spec/Sbpf.lean` matches Agave's sBPF v3; spec-gen's ELF → words extraction (checked by hash) | the same |
| Verified-build mark | Lean Verify image, verified on Solscan | same path, below (needs a public repo) |
| What the programs do | a full constant-product AMM with SPL/Token-2022 CPIs | a claim-ticket airdrop and a self-contained token; **no CPI** |

Honest scope: we meet lean-amm's bar and carry fewer assumptions, but for simpler programs. We do **not** yet
discharge CPI hypotheses: our programs avoid CPI entirely. The AMM is not launch-ready until it has an equal
theorem with the token-program calls proven rather than assumed; that work belongs with the CPI models being built
in `Solizardking/lean-solana-client` (this tree is structured to switch its `lean-solana-kit` require to that port).

Design note that made the automatic proof reach: key comparisons are a branch-free XOR/OR fold and one check
(`keyDiff`), not Kit's early-exit `pubkeyEq`, whose diamonds are why `refine_auto` times out on lean-svm's Vault
(`Spec/AUTO.md` in the kit).

## Reproduce

```sh
cd programs
sh scripts/build.sh          # lake build (source proofs) + lean-svm → build/*.so, prints sizes and sha256
sh scripts/check-build.sh    # the ELFs match BUILD-HASHES; Proof/Built/*.lean are exactly their instruction words
sh scripts/test.sh           # LiteSVM (Agave runtime): 18 airdrop + 18 p-token checks, including refusals
sh scripts/prove.sh          # the whole chain + #print axioms audit (refine_auto: allow ~1 h, ~12 GB RAM each)
```

Requirements: elan (Lean 4.36.0), Node 18+, Rust (tests), Solana CLI 4.x (sBPF v3).

## Devnet

Devnet program IDs are fixed by keys kept outside the repo (public addresses only):

* Airdrop: `2M7MNS3m1gvc5ESmZQivM2MML9vzkDL16hg54zv8owR9`
* p-token: `3ydob2yMN92J7yQ3vLkXu2SULCZ3BiQVjPYvP2Kfu3Vy`
* Deployer / upgrade authority (devnet): `9hwWf2DKJLrNgTs9vAAAJFiAE5UxuCpk9oFSn7h2tvN8`

**Not deployed yet.** The devnet RPC faucet is closed (HTTP 410) and the CLI airdrop is rate-limited, so the deployer
holds 0 SOL. Deploying needs about 0.04 SOL (rent 0.0113 + 0.0190 + program accounts) from https://faucet.solana.com
sent to the deployer address, then `sh scripts/deploy-devnet.sh`. Until then the pages show "not deployed yet".

## Mainnet launch (for the owner to sign; nothing below has been run)

Exact rent (`solana rent`, mainnet parameters):

| program | ELF | ProgramData (ELF + 45 B) rent | program account (36 B) rent | permanent total |
|---|---|---|---|---|
| Airdrop | 4,208 B | 0.011281075 SOL | 0.0004223 SOL | **0.011703375 SOL** |
| p-token | 7,224 B | 0.019047275 SOL | 0.0004223 SOL | **0.019469575 SOL** |
| **both** | | | | **0.03117295 SOL** |

During a deploy the CLI also holds a buffer of about the ProgramData rent (returned when the deploy finishes) and
pays write fees (~0.00005 SOL per program). Fund the deployer with **0.1 SOL** to cover both with margin; what is
left can be withdrawn.

### Upgrade authority: a Squads multisig

Recommended: create a Squads v4 multisig (e.g. 2-of-3 owner keys) at https://app.squads.so and use its **vault**
address as each program's upgrade authority. Deploy from a fresh hot wallet, then hand authority to the vault in the
same session, so no single hot key can upgrade a live program. Once the code is final, consider
`--final` (immutable).

### Commands (run on your own machine; you sign every one)

```sh
cd programs && sh scripts/check-build.sh            # the bytes you deploy are the bytes the theorems cover
solana-keygen new -o ~/.keys/musebook-mainnet-deployer.json
solana-keygen new -o ~/.keys/musebook-airdrop-mainnet.json     # program address (or grind a vanity one)
solana-keygen new -o ~/.keys/musebook-ptoken-mainnet.json
# send 0.1 SOL to: solana-keygen pubkey ~/.keys/musebook-mainnet-deployer.json
solana program deploy build/musebook_airdrop.so --program-id ~/.keys/musebook-airdrop-mainnet.json \
  --keypair ~/.keys/musebook-mainnet-deployer.json --upgrade-authority ~/.keys/musebook-mainnet-deployer.json -u mainnet-beta
solana program deploy build/musebook_ptoken.so --program-id ~/.keys/musebook-ptoken-mainnet.json \
  --keypair ~/.keys/musebook-mainnet-deployer.json --upgrade-authority ~/.keys/musebook-mainnet-deployer.json -u mainnet-beta
# hand the upgrade authority to the Squads vault (replace SQUADS_VAULT):
solana program set-upgrade-authority <AIRDROP_ID> --new-upgrade-authority SQUADS_VAULT --skip-new-upgrade-authority-signer-check \
  --keypair ~/.keys/musebook-mainnet-deployer.json -u mainnet-beta
solana program set-upgrade-authority <PTOKEN_ID> --new-upgrade-authority SQUADS_VAULT --skip-new-upgrade-authority-signer-check \
  --keypair ~/.keys/musebook-mainnet-deployer.json -u mainnet-beta
# check the chain holds exactly the proven bytes:
solana program dump <AIRDROP_ID> /tmp/a.so -u mainnet-beta && sha256sum /tmp/a.so   # = BUILD-HASHES line 1
solana program dump <PTOKEN_ID> /tmp/p.so -u mainnet-beta && sha256sum /tmp/p.so    # = BUILD-HASHES line 2
```

Then put the two IDs in `poc/web/live/config.js` under `mainnet.programs`, set `enabled: true`, and redeploy the
site. (`solana program dump` returns the ELF padded to the ProgramData length; compare the first 4,208 / 7,224
bytes if the CLI pads.)

### Verified build (Solscan / Explorer mark)

The kit's Lean Verify image rebuilds from a public repository in Docker and compares with the chain. It needs the
programs in a **public** repo: `solanaOS-lean` is private, so either make it public or publish `programs/` as its
own public repo (owner's choice). From that repo's root:

```sh
alias lean-verify='docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/build" ghcr.io/midtermdev/lean-verify:4.36.0'
lean-verify init musebook_airdrop 'lake build && lake exe lean-svm build Airdrop Airdrop.entrypoint -o "$OUT"'
lean-verify check <AIRDROP_ID>     # builds in Docker; when it matches the chain, prints the two solana-verify commands
lean-verify init musebook_ptoken 'lake build && lake exe lean-svm build PToken PToken.entrypoint -o "$OUT"'
lean-verify check <PTOKEN_ID>
git add verify && git commit -m "Lean Verify" && git push
# then run the printed solana-verify commands, signed by the upgrade authority (with Squads: as a vault transaction)
```

The mark says the chain holds what the repo builds; `bytecode_ok` says what that build does.
