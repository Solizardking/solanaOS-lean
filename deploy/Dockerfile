# syntax=docker/dockerfile:1.7
#
# solanaOS-lean PoC site: Caddy serving poc/web/, optionally gated on a full
# re-verification of the Lean proofs.
#
#   docker build -f deploy/Dockerfile -t solanaos-lean-web .                    # VERIFY=1 (default)
#   docker build -f deploy/Dockerfile --build-arg VERIFY=0 -t solanaos-lean-web .
#
# VERIFY=1  stage `verify` installs elan, runs `lake build`, the zero-sorry
#           gate, the axiom audit and the demo test suite. The image build FAILS
#           if any of them fails, and the transcript is published at /verify.txt.
#           Needs ~4 GB RAM and a few minutes (see DEPLOY.md for measured numbers).
# VERIFY=0  skips Lean entirely (seconds, tiny build host); /verify.txt says so.
#
# The Lean binaries are NOT shipped: the PoC pages are self-contained HTML/JS
# (their Lean parity is checked in the verify stage), and there is no server
# component — oracle/ is a differential-test harness, not a service.

ARG VERIFY=1
ARG CADDY_VERSION=2

# ---------------------------------------------------------------- verify
FROM ubuntu:24.04 AS verify-1
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
ARG GIT_SHA=unknown
ENV DEBIAN_FRONTEND=noninteractive \
    ELAN_HOME=/opt/elan \
    PATH=/opt/elan/bin:$PATH
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl git python3 xz-utils \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /src
# Toolchain layer first so source edits don't re-download Lean.
COPY lean-toolchain ./
RUN curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
      | sh -s -- -y --default-toolchain "$(cat lean-toolchain)" \
 && lean --version
COPY lakefile.lean lake-manifest.json ./
COPY Poc ./Poc
COPY Sbpf ./Sbpf
COPY proofs ./proofs
COPY scripts ./scripts
RUN set -eo pipefail; mkdir -p /out; \
    { echo "solanaOS-lean verification transcript"; \
      echo "commit:    ${GIT_SHA}"; \
      echo "toolchain: $(cat lean-toolchain) ($(lean --version))"; \
      echo "built:     $(date -u +%Y-%m-%dT%H:%M:%SZ)"; echo; \
      echo "== scripts/check-sorry.py";  python3 scripts/check-sorry.py; echo; \
      echo "== lake build";              lake build 2>&1; echo; \
      echo "== scripts/check-axioms.sh"; scripts/check-axioms.sh 2>&1; echo; \
      echo "== scripts/test.sh";         scripts/test.sh 2>&1; echo; \
      echo "ALL CHECKS PASSED"; \
    } | tee /out/verify.txt

FROM scratch AS verify-0
COPY deploy/verify-skipped.txt /out/verify.txt

FROM verify-${VERIFY} AS verify

# --------------------------------------------------------------- runtime
FROM caddy:${CADDY_VERSION}-alpine
COPY deploy/Caddyfile /etc/caddy/Caddyfile
COPY poc/web/ /srv/
COPY --from=verify /out/verify.txt /srv/verify.txt
ENV SITE_ADDRESS=:80
EXPOSE 80 443 443/udp
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD wget -q -O /dev/null http://127.0.0.1:8081/healthz || exit 1
