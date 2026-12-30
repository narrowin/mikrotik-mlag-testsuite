#!/usr/bin/env bash
# Start or remove the exact topology selected for this test on the hosted runner.
set -euo pipefail
test_name=$2
wiring=()
if [[ -x "$LAB/lab/with-members.sh" ]]; then
    wiring=("$LAB/lab/with-members.sh" "$test_name")
fi
profile=()
age=5m
if [[ "$LAB_NAME" == small-mac-move && "$test_name" == mac-age-relearn ]]; then
    profile=(age)
    age=10s
fi
echo "$1 $LAB_NAME for $test_name"
case "$1" in
    deploy)
        sudo env "CHR_IMAGE=$CHR_IMAGE" "MLAG_LACP_FALLBACK=$MLAG_LACP_FALLBACK" \
            "MLAG_HEARTBEAT=${MLAG_HEARTBEAT:-}" "${wiring[@]}" timeout 900 tests/shared/start.sh "$LAB" "${profile[@]}"
        ;;
    destroy)
        sudo env "CHR_IMAGE=$CHR_IMAGE" "MLAG_LACP_FALLBACK=$MLAG_LACP_FALLBACK" "SMALL_MAC_MOVE_AGE=$age" \
            "MLAG_HEARTBEAT=${MLAG_HEARTBEAT:-}" "${wiring[@]}" containerlab destroy -t "$LAB/lab/topology.clab.yml" --cleanup
        ;;
    *) exit 2 ;;
esac
