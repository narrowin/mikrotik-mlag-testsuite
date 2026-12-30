#!/bin/sh
set -eu

# Host N is the node hostN.
n=$(hostname)
n=${n#host}

# miimon 100 stops sending on a cut cable, lacp_rate fast matches the switches, and the fixed MAC keeps the bond's cable choice in every run.
# COUPLED_CONTROL, set to off in Small strict only, makes the bond stop sending when the partner stops collecting.
ip link add bond0 address "02:00:00:00:00:0$n" type bond mode 802.3ad miimon 100 lacp_rate fast \
    xmit_hash_policy "${BOND_XMIT_HASH_POLICY:-layer2}"${COUPLED_CONTROL:+ coupled_control $COUPLED_CONTROL}
# A cable joins a bond only while it is down.
for cable in eth1 eth2; do
    ip link set "$cable" down
    ip link set "$cable" master bond0
done
ip address add "10.0.10.$n/24" dev bond0
ip link set bond0 up
# The Small lab sets this on host1 and host2, and the shared MAC lab with bystanders
# sets it on host4 and host5. An unanswered ARP request during
# prolonged one-way loss can pause the pinger and hide the recovery time.
if [ -n "${PING_NEIGHBOUR:-}" ]; then
    ip neigh replace "10.0.10.$PING_NEIGHBOUR" lladdr "02:00:00:00:00:0$PING_NEIGHBOUR" nud permanent dev bond0
fi
# SHARED_MAC, set to yes in Small shared MAC only, gives host2 a second interface with host1's MAC,
# so both switches see that MAC on two MLAG bonds.
# The interface sends only what a test sends from it: it has no IPv6, and host2 and host3 hold each other's MAC
# as a fixed neighbour entry, so no ARP request is sent for either.
if [ "${SHARED_MAC:-}" = yes ] && [ "$n" = 2 ]; then
    ip link add shared-mac link bond0 address 02:00:00:00:00:01 type macvlan mode bridge
    if [ -e /proc/sys/net/ipv6/conf/shared-mac/disable_ipv6 ]; then
        echo 1 > /proc/sys/net/ipv6/conf/shared-mac/disable_ipv6
    fi
    ip address add 10.0.10.12/24 dev shared-mac
    ip link set shared-mac up
    ip neigh replace 10.0.10.3 lladdr 02:00:00:00:00:03 dev shared-mac nud permanent
    # A sender that names only the address would leave from bond0 with host2's own MAC, so this address gets its own route.
    ip route add 10.0.10.0/24 dev shared-mac src 10.0.10.12 table 12
    ip rule add from 10.0.10.12 lookup 12
fi
if [ "${SHARED_MAC:-}" = yes ] && [ "$n" = 3 ]; then
    ip neigh replace 10.0.10.12 lladdr 02:00:00:00:00:01 dev bond0 nud permanent
fi
# A second interface on host2's bond loads its cable to switch1, which no other stream uses.
# The layer2 hash takes the last bit of both MACs, so an odd MAC here and host3's odd MAC use eth1 in both directions.
# Small shared MAC leaves it out, because its test counts the sync frames of one shared MAC only.
if [ "${SHARED_MAC:-}" != yes ] && [ "$n" = 2 ]; then
    # Each interface answers ARP only for its own address and sends its own address in ARP requests,
    # so the other hosts keep bond0's MAC for host2's own address.
    echo 1 > /proc/sys/net/ipv4/conf/all/arp_ignore
    echo 2 > /proc/sys/net/ipv4/conf/all/arp_announce
    # Replies arrive on the interface that sent the ping while the best route to host3 is bond0.
    echo 0 > /proc/sys/net/ipv4/conf/all/rp_filter
    echo 0 > /proc/sys/net/ipv4/conf/default/rp_filter
    ip link add via-switch1 link bond0 address 02:00:00:00:00:21 type macvlan mode bridge
    # The higher route metric keeps bond0 the route for host2's own traffic.
    ip address add 10.0.10.21/24 dev via-switch1 metric 100
    ip link set via-switch1 up
fi
