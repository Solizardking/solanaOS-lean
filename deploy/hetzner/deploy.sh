#!/usr/bin/env bash
# Hetzner Cloud deploy for the solanaOS-lean PoC site, via the hcloud CLI.
#
#   export HCLOUD_TOKEN=...           # Read & Write token for ONE Hetzner project
#   deploy/hetzner/deploy.sh plan     # default; prints what `up` would create, changes nothing
#   deploy/hetzner/deploy.sh up --yes # create ssh-key + firewall + server (billing starts)
#   deploy/hetzner/deploy.sh status
#   deploy/hetzner/deploy.sh down --yes   # delete the server (stops billing), keeps firewall/key
#
# Settings (env, all optional):
#   NAME=solanaos-lean   TYPE=cx23   LOCATION=nbg1   IMAGE=ubuntu-24.04
#   DOMAIN=lean.example.com   (unset => plain HTTP on the IP, SITE_ADDRESS=:80)
#   SSH_PUBKEY=~/.ssh/id_ed25519.pub
#   REPO_URL=https://github.com/Solizardking/solanaOS-lean.git   REF=main
#   VERIFY=0   (1 = also re-run the Lean proofs during the image build; needs >=4 GB RAM)
# If CX23 is out of stock in your location (Hetzner often lists it as
# unavailable), try TYPE=cpx22 or TYPE=cax11 (Arm64; the image builds natively).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

cmd="${1:-plan}"; confirm="${2:-}"
NAME="${NAME:-solanaos-lean}"; TYPE="${TYPE:-cx23}"; LOCATION="${LOCATION:-nbg1}"
IMAGE="${IMAGE:-ubuntu-24.04}"; DOMAIN="${DOMAIN:-}"
SSH_PUBKEY="${SSH_PUBKEY:-$HOME/.ssh/id_ed25519.pub}"
REPO_URL="${REPO_URL:-https://github.com/Solizardking/solanaOS-lean.git}"
REF="${REF:-main}"; VERIFY="${VERIFY:-0}"
SITE_ADDRESS="${DOMAIN:-:80}"

need() { command -v "$1" >/dev/null || { echo "missing: $1 (https://github.com/hetznercloud/cli)" >&2; exit 1; }; }
render() {
  sed -e "s|__SITE_ADDRESS__|$SITE_ADDRESS|g" -e "s|__VERIFY__|$VERIFY|g" \
      -e "s|__REPO_URL__|$REPO_URL|g" -e "s|__REF__|$REF|g" "$here/cloud-init.yaml"
}
need_yes() { [ "$confirm" = "--yes" ] || { echo "refusing: pass --yes to $cmd" >&2; exit 2; }; }

case "$cmd" in
  plan)
    if [ -n "$DOMAIN" ]; then next_step="point an A record for $DOMAIN at the server IP; Caddy then issues the certificate."
    else next_step="browse http://<server-ip>/ (no TLS without a domain)."; fi
    cat <<PLAN
Would create in the Hetzner project behind \$HCLOUD_TOKEN:
  ssh-key   $NAME        <- $SSH_PUBKEY
  firewall  $NAME        (in: 22/tcp, 80/tcp, 443/tcp, 443/udp)
  server    $NAME  type=$TYPE  image=$IMAGE  location=$LOCATION
            cloud-init: docker + clone $REPO_URL@$REF, docker compose up (VERIFY=$VERIFY)
  site      SITE_ADDRESS=$SITE_ADDRESS
Cost: ${TYPE} hourly-billed with a monthly cap (CX23 ~ EUR 5.99/mo incl. IPv4, excl. VAT).
After 'up': $next_step
--- rendered cloud-init ---
PLAN
    render ;;
  up)
    need hcloud; need_yes
    : "${HCLOUD_TOKEN:?set HCLOUD_TOKEN}"
    [ -f "$SSH_PUBKEY" ] || { echo "no ssh public key at $SSH_PUBKEY (set SSH_PUBKEY)" >&2; exit 1; }
    hcloud ssh-key describe "$NAME" >/dev/null 2>&1 || hcloud ssh-key create --name "$NAME" --public-key-from-file "$SSH_PUBKEY" --label app=solanaos-lean
    hcloud firewall describe "$NAME" >/dev/null 2>&1 || hcloud firewall create --name "$NAME" --rules-file "$here/firewall.json" --label app=solanaos-lean
    ud="$(mktemp)"; trap 'rm -f "$ud"' EXIT; render > "$ud"
    hcloud server create --name "$NAME" --type "$TYPE" --image "$IMAGE" --location "$LOCATION" \
      --ssh-key "$NAME" --firewall "$NAME" --user-data-from-file "$ud" --label app=solanaos-lean
    echo "Server up. The first docker build takes a few minutes: ssh root@<ip> tail -f /var/log/solanaos-lean-deploy.log" ;;
  status)
    need hcloud; hcloud server describe "$NAME" -o format='{{.Name}} {{.Status}} {{.PublicNet.IPv4.IP}} {{.ServerType.Name}}{{"\n"}}' ;;
  down)
    need hcloud; need_yes; hcloud server delete "$NAME"
    echo "Server deleted. Firewall and ssh-key '$NAME' remain (free); delete with: hcloud firewall delete $NAME; hcloud ssh-key delete $NAME" ;;
  *) echo "usage: $0 [plan|up --yes|status|down --yes]" >&2; exit 2 ;;
esac
