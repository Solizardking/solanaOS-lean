# Hosting solanaOS-lean

What there is to host, and three ways to host it: Cloudflare, Hetzner, AWS.

## What is hostable

| Piece | Hostable? | Notes |
| --- | --- | --- |
| `poc/web/*.html` — the ten PoC front ends | **Yes** | Self-contained static HTML/JS (the Lean models are re-implemented in the page). No build step, no backend, no secrets. `perps.html`'s optional live-data panel calls `https://api.imperial.space` from the *browser*; nothing is proxied by the host. |
| Verification transcript | **Yes (optional)** | The Docker build can re-run `lake build`, the zero-sorry gate, the axiom audit and the demo suite, and publish the transcript at `/verify.txt`. |
| Docs (`*.md`, `docs/`) | Not hosted | Markdown, rendered by GitHub. |
| `oracle/`, `sbpf-oracle`, `jit/difftest` | **No (not a service)** | Differential-test harnesses: CLIs that run in CI and exit. Nothing listens on a port. |
| Lean demo binaries (`poc-*`) | **No** | One-shot CLIs. Their output is the PASS/FAIL line, not a server. |
| `lean-solana-client` (`lsc`, gossip/vote) | **Not here** | Lives in its own repo and is pinned by `client/PINNED.md`; a long-running node needs its own deployment and funded keys. |

So the only thing to host is a **static site**. That is why Cloudflare is the recommended host; Hetzner and AWS reuse one container and make sense if you want a single box, your own domain handling, or a place to add a server component later.

The production copy at `clawdcompute.us/lean/poc/...` is a separate deployment and is untouched by anything here. The container mirrors its `/lean/poc/<app>` URL layout in addition to serving the apps at `/<app>`.

## Comparison

| | **Cloudflare Workers static assets** | **Hetzner Cloud + Caddy** | **AWS Lightsail container** |
| --- | --- | --- | --- |
| Cost | Free tier covers static assets | CX23 about EUR 5.99/mo incl. IPv4, excl. VAT (hourly with monthly cap); `cx23` is often "unavailable" — fall back to `cpx22` or Arm `cax11` | Nano power about USD 7/mo flat (check current pricing) |
| TLS | Automatic | Caddy + Let's Encrypt (needs a domain) | Lightsail endpoint (`*.cs.amazonlightsail.com`), custom domain via a Lightsail certificate |
| Servers to patch | None | One Ubuntu VM (ufw + unattended-upgrades set by cloud-init) | None |
| Re-verifies Lean at deploy | No | Optional (`VERIFY=1`, needs about 4 GB RAM) | Optional (build on your machine) |
| Config | `wrangler.toml`, `poc/web/_headers` | `deploy/Dockerfile`, `deploy/docker-compose.yml`, `deploy/Caddyfile`, `deploy/hetzner/` | same image + `deploy/aws/` |
| What you provide | Cloudflare account (+ API token for non-interactive), optional zone for a custom domain | Hetzner Cloud project + Read/Write API token, SSH public key, optional domain with DNS you control | AWS credentials with the Lightsail permissions below, Docker + `lightsailctl` on the machine that pushes |

**Recommendation: Cloudflare.** Static pages, no servers, no cost, global edge, and the least to maintain. Use Hetzner if you want it on a box you control with your own domain, AWS if you need it inside an AWS account.

None of the scripts deploy anything unless you pass `--yes`; `plan` (the default) prints what would be created.

## 1. Cloudflare

```bash
npx wrangler deploy --dry-run     # validate, no account needed
npx wrangler dev                  # preview on http://localhost:8787
npx wrangler login                # or: export CLOUDFLARE_API_TOKEN=... (Workers Scripts: Edit)
npx wrangler deploy               # https://solanaos-lean-poc.<subdomain>.workers.dev
```

For a custom domain, uncomment `routes` in `wrangler.toml` (the zone must be on the same Cloudflare account). `/perps` serves `perps.html`, and `/perps.html` redirects to `/perps`.

## 2. Hetzner (Docker + Caddy)

Local test of the exact image, any Docker host:

```bash
cd deploy && cp .env.example .env     # SITE_ADDRESS=:80 for local, a domain for real TLS
docker compose up -d --build          # VERIFY=0 default in .env.example; 1 re-proves the Lean code
curl localhost/healthz
```

On Hetzner with the `hcloud` CLI:

```bash
export HCLOUD_TOKEN=...               # Read & Write token for one project
DOMAIN=lean.example.com deploy/hetzner/deploy.sh plan        # review
DOMAIN=lean.example.com deploy/hetzner/deploy.sh up --yes    # ssh-key + firewall + server (billing starts)
# then: A record  lean.example.com -> <server ip>   (Caddy issues the cert on first request)
deploy/hetzner/deploy.sh status
deploy/hetzner/deploy.sh down --yes   # delete the server
```

Without `DOMAIN` the site serves plain HTTP on the IP. cloud-init installs Docker, opens only 22/80/443, clones the public repo and runs `docker compose up -d --build`; the log is `/var/log/solanaos-lean-deploy.log` on the server. To update: `ssh root@<ip> 'cd /opt/solanaos-lean && git pull && cd deploy && docker compose up -d --build'`.

## 3. AWS (Lightsail container service)

```bash
export AWS_PROFILE=...  AWS_REGION=us-east-1
deploy/aws/lightsail.sh plan
deploy/aws/lightsail.sh up --yes      # create service, build + push image, deploy
deploy/aws/lightsail.sh status        # prints the *.cs.amazonlightsail.com URL
deploy/aws/lightsail.sh down --yes
```

The container serves plain HTTP on :80 (`SITE_ADDRESS=:80`) and Lightsail terminates TLS. The pushing machine needs Docker and the [`lightsailctl`](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-install-software.html) plugin.

**IAM:** the policy in `deploy/aws/iam-policy.json` lists the Lightsail container actions needed (create/update/delete service, register image, create deployment, read operations; certificates are only for a custom domain). The IAM user the box currently uses (`clawd`) reportedly has almost none of these, so attach that policy to a dedicated deploy user rather than widening `clawd`. Scope `Resource` to your account's `ContainerService/*` ARNs if you prefer; some read actions only accept `*`.

## What was verified

- `wrangler deploy --dry-run` passes; `wrangler dev` serves `/`, `/perps`, `/ptoken`, redirects `/perps.html`, 404s unknown paths and sends the security headers.
- `deploy/Caddyfile` passes `caddy validate` (v2.10.2) and, run against `poc/web/`, serves `/`, `/perps`, `/perps.html`, `/lean/poc/perps`, `/healthz`, `/verify.txt`, a 404 page and the security headers.
- The Lean verify stage's commands were run on exactly the files the Dockerfile copies: zero-sorry gate OK, `lake build` green, axiom audit (578 theorems, standard axioms only), 10 demos + oracle selftest PASS (about 25 s on 8 cores, about 3 GB peak RSS across parallel Lean jobs).
- The Dockerfile passes `hadolint` (only the unpinned-apt and untagged-`FROM` style warnings). **The image itself was not built**: there is no Docker on the machine this was prepared on. Build it once (`docker compose build`) before relying on it.
- The `hcloud` and `aws` scripts were checked for syntax and `plan` output only. Nothing was created on any cloud.

## 4. Fly.io (new 8 Bit org)

This is the hosting contract for moving the PoC static site onto the new Fly
org, alongside the prover and the gossip client. Nothing in this section
creates apps, volumes, IPs, or DNS records; deploy only after review.

```bash
# from the repo root, after the musebook-lean-poc app exists in org 8 Bit
fly deploy . --config deploy/fly/fly.toml --ha=false
```

- App name: `musebook-lean-poc`
- Image: existing `deploy/Dockerfile` (Caddy, `VERIFY=0` by default)
- Machine: `shared-cpu-1x` 256MB, `auto_stop_machines = "stop"`, `min_machines_running = 0`
- HTTP only (Fly terminates TLS). No dedicated IPv4 (~$0.15/mo idle rootfs; ~$2.19/mo if left running).
- Intended public names (not changed by this PR): `https://lean.clawdcompute.us` and, later, a Cloudflare path route for `https://clawdcompute.us/lean/*` so the current Cloudflare copy can be cut over without moving the rest of clawdcompute.us.
- No secrets. Optional `VERIFY=1` build arg re-runs the Lean gate during the image build (~4 GB RAM at build time).

See `deploy/fly/fly.toml`.

