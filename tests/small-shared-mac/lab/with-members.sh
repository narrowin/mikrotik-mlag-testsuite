#!/bin/sh
# Run the deploy or destroy command with the wiring for the named test.
# Both senders hash to eth1. The original controls keep their default wiring.
set -eu
export SHARED_MAC_HOST1_PRIMARY_MEMBER=eth1
export SHARED_MAC_HOST1_SECONDARY_MEMBER=eth2
export SHARED_MAC_HOST2_PRIMARY_MEMBER=eth1
export SHARED_MAC_HOST2_SECONDARY_MEMBER=eth2
export SHARED_MAC_HOST1_MACVLAN=no

# Route the sequential move and the overlapping bursts through the same peer.
test_name=${1:-}
case "$test_name" in
    heartbeat-control | heartbeat-interruption | sequential-move) test_name=duplicate-burst-secondary-long-silent ;;
esac

case "$test_name" in
    duplicate-burst-secondary-long-silent | duplicate-burst-secondary-long-continuing)
        export SHARED_MAC_HOST1_MACVLAN=yes
        ;;
esac

case "$test_name" in
    duplicate-burst-secondary-short | duplicate-burst-secondary-long | duplicate-burst-secondary-long-silent | duplicate-burst-secondary-long-continuing)
        export SHARED_MAC_HOST1_PRIMARY_MEMBER=eth2
        export SHARED_MAC_HOST1_SECONDARY_MEMBER=eth1
        export SHARED_MAC_HOST2_PRIMARY_MEMBER=eth2
        export SHARED_MAC_HOST2_SECONDARY_MEMBER=eth1
        ;;
    duplicate-burst-split-short | duplicate-burst-split-long)
        export SHARED_MAC_HOST2_PRIMARY_MEMBER=eth2
        export SHARED_MAC_HOST2_SECONDARY_MEMBER=eth1
        ;;
esac

shift
exec "$@"
