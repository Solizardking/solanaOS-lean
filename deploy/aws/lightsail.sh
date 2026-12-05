#!/usr/bin/env bash
# AWS Lightsail container service for the solanaOS-lean PoC site: the same image
# as Hetzner, but with TLS terminated by Lightsail (the container serves :80).
#
#   export AWS_PROFILE=...  (or AWS_ACCESS_KEY_ID/AWS_SECRET_ACCESS_KEY) AWS_REGION=us-east-1
#   deploy/aws/lightsail.sh plan        # default: prints the plan, changes nothing
#   deploy/aws/lightsail.sh up --yes    # create service, build + push image, deploy (billing starts)
#   deploy/aws/lightsail.sh status
#   deploy/aws/lightsail.sh down --yes  # delete the service (stops billing)
#
# Needs locally: aws CLI v2, the lightsailctl plugin (push-container-image) and
# Docker. IAM actions required: deploy/aws/iam-policy.json.
# Settings: SERVICE=solanaos-lean POWER=nano SCALE=1 VERIFY=0 (1 = also re-run the Lean proofs in the build)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; root="$(cd "$here/../.." && pwd)"
cmd="${1:-plan}"; confirm="${2:-}"
SERVICE="${SERVICE:-solanaos-lean}"; POWER="${POWER:-nano}"; SCALE="${SCALE:-1}"; VERIFY="${VERIFY:-0}"
REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-us-east-1}}"
need() { command -v "$1" >/dev/null || { echo "missing: $1" >&2; exit 1; }; }
need_yes() { [ "$confirm" = "--yes" ] || { echo "refusing: pass --yes to $cmd" >&2; exit 2; }; }

case "$cmd" in
  plan)
    cat <<PLAN
Would, in region $REGION:
  1. aws lightsail create-container-service --service-name $SERVICE --power $POWER --scale $SCALE
  2. docker build -f deploy/Dockerfile --build-arg VERIFY=$VERIFY -t $SERVICE:latest .
  3. aws lightsail push-container-image --service-name $SERVICE --label web --image $SERVICE:latest
  4. aws lightsail create-container-service-deployment ... (container 'web', HTTP :80, health check /healthz)
Cost: Lightsail container power '$POWER' (nano ~ USD 7/mo flat, 0.25 vCPU / 512 MB; verify on the pricing page),
      TLS + a *.cs.amazonlightsail.com URL included. Custom domain: create a Lightsail certificate, validate
      the DNS records it prints, then update-container-service --public-domain-names.
PLAN
    ;;
  up)
    need aws; need docker; need_yes
    aws lightsail get-container-services --service-name "$SERVICE" --region "$REGION" >/dev/null 2>&1 \
      || aws lightsail create-container-service --service-name "$SERVICE" --power "$POWER" --scale "$SCALE" --region "$REGION"
    echo "waiting for service to leave PENDING..."
    for _ in $(seq 1 60); do
      st="$(aws lightsail get-container-services --service-name "$SERVICE" --region "$REGION" --query 'containerServices[0].state' --output text)"
      case "$st" in READY|RUNNING|DEPLOYING) break ;; DISABLED|FAILED) echo "service state $st" >&2; exit 1 ;; esac
      sleep 10
    done
    docker build -f "$root/deploy/Dockerfile" --build-arg VERIFY="$VERIFY" \
      --build-arg GIT_SHA="$(git -C "$root" rev-parse --short HEAD)" -t "$SERVICE:latest" "$root"
    img="$(aws lightsail push-container-image --service-name "$SERVICE" --label web --image "$SERVICE:latest" --region "$REGION" \
            --output text --query 'containerImage.image')"
    echo "pushed $img"
    aws lightsail create-container-service-deployment --service-name "$SERVICE" --region "$REGION" \
      --containers "{\"web\":{\"image\":\"$img\",\"ports\":{\"80\":\"HTTP\"},\"environment\":{\"SITE_ADDRESS\":\":80\"}}}" \
      --public-endpoint '{"containerName":"web","containerPort":80,"healthCheck":{"path":"/healthz","successCodes":"200","intervalSeconds":30,"timeoutSeconds":5,"healthyThreshold":2,"unhealthyThreshold":3}}'
    echo "Deployment started. URL: aws lightsail get-container-services --service-name $SERVICE --query 'containerServices[0].url'" ;;
  status)
    need aws
    aws lightsail get-container-services --service-name "$SERVICE" --region "$REGION" \
      --query 'containerServices[0].{state:state,power:power,scale:scale,url:url}' ;;
  down)
    need aws; need_yes
    aws lightsail delete-container-service --service-name "$SERVICE" --region "$REGION"
    echo "deleted $SERVICE" ;;
  *) echo "usage: $0 [plan|up --yes|status|down --yes]" >&2; exit 2 ;;
esac
