#!/usr/bin/env bash
# Install @musebook/solanaos-kit into a sandbox (E2B or any Linux box) WITHOUT npm publishing.
#
#   On the host:    pnpm pack:sandbox            -> packages/kit/.pack/musebook-solanaos-kit-<ver>.tgz
#   In the sandbox: scripts/sandbox-install.sh <tarball|git>
#
#   sandbox-install.sh ./musebook-solanaos-kit-0.1.0.tgz     # from a copied tarball
#   sandbox-install.sh git                                    # build from the repo (needs read access)
#
# Installs into ~/.solanaos-kit and links the `solanaos-kit` CLI into ~/.local/bin.
# Secrets are never baked in: pass OPENROUTER_API_KEY / LEAN_PROVER_TOKEN as sandbox env vars,
# or mount an env file and set SOLANAOS_ENV_FILE.
set -euo pipefail
src="${1:-git}"
home="${SOLANAOS_KIT_HOME:-$HOME/.solanaos-kit}"
mkdir -p "$home" "$HOME/.local/bin"
command -v node >/dev/null || { echo "node >= 22 required" >&2; exit 1; }
if [[ "$src" == "git" ]]; then
  ref="${SOLANAOS_LEAN_REF:-main}"
  tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
  git clone --depth 1 --branch "$ref" "${SOLANAOS_LEAN_GIT:-https://github.com/Solizardking/solanaOS-lean}" "$tmp/repo"
  (cd "$tmp/repo/packages/kit" && npx -y pnpm@10.15.1 install --frozen-lockfile && npx -y pnpm@10.15.1 build && npx -y pnpm@10.15.1 pack --pack-destination "$tmp")
  src="$(ls "$tmp"/musebook-solanaos-kit-*.tgz)"
fi
cd "$home"
[[ -f package.json ]] || echo '{"name":"solanaos-kit-sandbox","private":true,"type":"module"}' > package.json
npm install --no-audit --no-fund "$src" @solana/kit@^8.6.0
ln -sf "$home/node_modules/@musebook/solanaos-kit/dist/cli.js" "$HOME/.local/bin/solanaos-kit"
chmod +x "$home/node_modules/@musebook/solanaos-kit/dist/cli.js"
echo "installed: $(node -e "console.log(require('$home/node_modules/@musebook/solanaos-kit/package.json').version)")  ->  ~/.local/bin/solanaos-kit"
