#!/bin/sh
set -eu

case "$(hostname)" in
    host1) host=11 ;;
    host2) host=12 ;;
    mac-move-host) host=50 ;;
esac

# Check carrier every 100 ms. The LACP hosts match the switches' fast timers.
if [ "$host" = 50 ]; then
    ip link add bond0 address "02:00:00:11:00:$host" type bond mode active-backup miimon 100 num_grat_arp 1
else
    ip link add bond0 address "02:00:00:11:00:$host" type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer2+3
fi
for cable in eth1 eth2; do
    ip link set "$cable" down
    ip link set "$cable" master bond0
    ip link set "$cable" up
done
ip address add "10.110.0.$host/24" dev bond0
ip link set bond0 up

if [ "$host" = 50 ]; then
    ip link set bond0 type bond active_slave "${MAC_MOVE_INITIAL_MEMBER:-eth1}"
fi

# Keep the unknown-unicast probe readable without an ARP reply.
if [ "$host" = 11 ] && [ "${SMALL_MAC_MOVE_AGE:-5m}" = 5m ]; then
    ip neigh replace 10.110.0.99 lladdr 02:00:00:11:00:99 nud permanent dev bond0
fi

# The age case must deliver IP packets while the MAC-move host cannot answer ARP.
if [ "${SMALL_MAC_MOVE_AGE:-5m}" = 10s ]; then
    if [ "$host" = 50 ]; then
        for peer in 11 12; do
            ip neigh replace "10.110.0.$peer" lladdr "02:00:00:11:00:$peer" nud permanent dev bond0
        done
    else
        ip neigh replace 10.110.0.50 lladdr 02:00:00:11:00:50 nud permanent dev bond0
    fi
fi

# A second interface on host1's bond loads host1's and host2's cables to switch2, which no other stream uses both ways.
# The layer2+3 hash takes the last bit of both MACs and both addresses. An odd MAC with an even address
# changes that bit, so this stream uses eth2 at both hosts in both directions.
if [ "$host" = 11 ]; then
    # Each interface answers ARP only for its own address and sends its own address in ARP requests,
    # so the other hosts keep bond0's MAC for host1's own address.
    echo 1 > /proc/sys/net/ipv4/conf/all/arp_ignore
    echo 2 > /proc/sys/net/ipv4/conf/all/arp_announce
    # Replies arrive on the interface that sent the ping while the best route to host2 is bond0.
    echo 0 > /proc/sys/net/ipv4/conf/all/rp_filter
    echo 0 > /proc/sys/net/ipv4/conf/default/rp_filter
    ip link add via-switch2 link bond0 address 02:00:00:11:00:21 type macvlan mode bridge
    # The higher route metric keeps bond0 the route for host1's own traffic.
    ip address add 10.110.0.22/24 dev via-switch2 metric 100
    ip link set via-switch2 up
    # Permanent neighbours at both ends keep this stream sending in a long outage: when ARP gets no answer, ping stops sending.
    ip neigh replace 10.110.0.12 lladdr 02:00:00:11:00:12 nud permanent dev via-switch2
elif [ "$host" = 12 ]; then
    ip neigh replace 10.110.0.22 lladdr 02:00:00:11:00:21 nud permanent dev bond0
fi

# In the bonded peer link labs the stream host2-to-mac-move-host gets permanent neighbours for the same reason.
if [ "${BONDED_PEER_LINK:-}" = yes ]; then
    case "$host" in
        12) ip neigh replace 10.110.0.50 lladdr 02:00:00:11:00:50 nud permanent dev bond0 ;;
        50) ip neigh replace 10.110.0.12 lladdr 02:00:00:11:00:12 nud permanent dev bond0 ;;
    esac
fi
