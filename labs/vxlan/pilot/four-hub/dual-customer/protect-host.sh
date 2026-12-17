#!/bin/sh
set -eu

docker update --cpu-shares "${FOUR_HUB_CPU_SHARES:-8192}" \
    --memory 1g --memory-reservation 512m --memory-swap 1g \
    clab-vpn-two-customer-four-hub-ingress \
    clab-vpn-two-customer-four-hub-hub-a clab-vpn-two-customer-four-hub-hub-b \
    clab-vpn-two-customer-four-hub-hub-c clab-vpn-two-customer-four-hub-hub-d \
    clab-vpn-two-customer-four-hub-site-1 clab-vpn-two-customer-four-hub-site-2
