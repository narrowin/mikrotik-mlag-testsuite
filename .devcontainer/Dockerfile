FROM ghcr.io/astral-sh/uv:0.13.9 AS uv
# No containerlab release has the native mikrotik_chr kind yet (docs/adr/0020).
FROM golang:1.26 AS containerlab
RUN CGO_ENABLED=0 go install github.com/srl-labs/containerlab@b58232c09cc1ff65f206fe1a1dab770592503540

FROM ghcr.io/srl-labs/containerlab/devcontainer-dind-slim:0.83.0

USER root
COPY --from=uv /uv /usr/local/bin/uv
COPY --from=containerlab /go/bin/containerlab /usr/bin/containerlab
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends tshark \
    && rm -rf /var/lib/apt/lists/*

USER vscode
