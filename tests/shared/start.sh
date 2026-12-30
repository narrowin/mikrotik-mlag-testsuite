#!/bin/sh
# Deploy one lab: tests/shared/start.sh <lab-folder> [age]
set -eu

usage() { echo "Usage: $0 <lab-folder> [age]" >&2; exit 1; }
[ $# -ge 1 ] && [ $# -le 2 ] || usage
[ -f "$1/lab/topology.clab.yml" ] || { echo "No lab/topology.clab.yml in $1" >&2; exit 1; }

# Small-mac-move reads the MAC ageing timer. Use the default five minutes except when
# the host must age out during the 25 s silence of mac-age-relearn.
case "${2:-}" in
    "") SMALL_MAC_MOVE_AGE=5m ;;
    age) SMALL_MAC_MOVE_AGE=10s ;;
    *) usage ;;
esac
export SMALL_MAC_MOVE_AGE

# The MLAG topologies take the campaign CHR image from this one pin (docs/adr/0021).
# A release run sets CHR_IMAGE to the release instead.
CHR_IMAGE=${CHR_IMAGE:-$(cat "$(dirname "$0")/chr-image")}
export CHR_IMAGE
echo "CHR image: $CHR_IMAGE"

# The host image needs no build context, so the Dockerfile comes on standard input.
docker build -t mlag-host:local - < "$(dirname "$0")/host.Dockerfile"
cd "$1/lab"
name=$(sed -n 's/^name: *//p' topology.clab.yml)
# Containerlab checks the collector bind path before it creates the node directory.
mkdir -p "clab-$name/syslog"
# Bonds and MLAG may still be forming when this returns.
# nw test run waits for them up to the lab file's start_deadline_s.
# Host configuration waits for switch health. Leave a worker for every node so
# the waiting hosts cannot delay a switch and leave CHR ports without carrier.
case "$name" in
    two-pair-rstp|two-pair-rstp-strict|medium-mlag-rstp-access-root) set -- --max-workers 7 ;;
    *) set -- ;;
esac
containerlab deploy -t topology.clab.yml "$@" &
deploy=$!
# A switch whose startup config fails never becomes healthy, and the deploy would wait
# for it without end, so stop the deploy at the first failed import.
while kill -0 "$deploy" 2>/dev/null; do
    for c in $(docker ps -q --filter "label=containerlab=$name"); do
        failed=$(docker logs "$c" 2>&1 | grep -m1 'startup config import FAILED' || true)
        if [ -n "$failed" ]; then
            echo "Stopping the deploy: $(docker inspect -f '{{.Name}}' "$c" | tr -d /) $failed" >&2
            kill "$deploy"
            wait "$deploy" || true
            exit 1
        fi
    done
    sleep 5
done
wait "$deploy"
