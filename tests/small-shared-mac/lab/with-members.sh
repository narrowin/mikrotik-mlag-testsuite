#!/bin/sh
# Run the deploy or destroy command with the wiring for the named test.
# Both senders hash to eth1. The original controls keep their default wiring.
set -eu
export SHARED_MAC_HOST1_PRIMARY_MEMBER=eth1
export SHARED_MAC_HOST1_SECONDARY_MEMBER=eth2
export SHARED_MAC_HOST2_PRIMARY_MEMBER=eth1
export SHARED_MAC_HOST2_SECONDARY_MEMBER=eth2

case "${1:-}" in
    duplicate-burst-secondary-short | duplicate-burst-secondary-long)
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
