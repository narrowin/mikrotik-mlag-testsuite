#!/bin/sh
set -eu

# Host N is the node hostN and uses 1N as its address and MAC suffix.
n=$(hostname)
n=1${n#host}

# miimon 100 stops sending on a cut cable and lacp_rate fast matches the switches.
# The default MACs and addresses use the primary path. The strict labs can set host1 to .10
# to select the secondary path with the same links, MACs and layer2+3 hash.
ip link add bond0 address "02:00:00:11:00:$n" type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer2+3
expected=0
if [ "${1:-}" = rx-all ] && [ "$n" = 12 ]; then
    expected=1
    ip link set bond0 type bond all_slaves_active 1
fi
# Verify the default in the comparison labs too, before adding members or addresses.
actual=$(cat /sys/class/net/bond0/bonding/all_slaves_active)
if [ "$actual" != "$expected" ]; then
    echo "$(hostname) bond0 all_slaves_active=$actual, expected $expected" >&2
    exit 1
fi
echo "$(hostname) bond0 all_slaves_active=$actual"
# A cable joins a bond only while it is down.
for cable in eth1 eth2; do
    ip link set "$cable" down
    ip link set "$cable" master bond0
done
host1_octet=${TWO_PAIR_HOST1_OCTET:-11}
case "$host1_octet" in
    10|11) ;;
    *) echo "TWO_PAIR_HOST1_OCTET must be 10 or 11" >&2; exit 1 ;;
esac
case "$n" in
    11) address=$host1_octet; peer_address=12; peer_mac=12 ;;
    12) address=12; peer_address=$host1_octet; peer_mac=11 ;;
esac
ip address add "10.110.0.$address/24" dev bond0
ip link set bond0 up
# A permanent neighbour keeps the pinger sending while the switches drop traffic.
ip neigh replace "10.110.0.$peer_address" lladdr "02:00:00:11:00:$peer_mac" nud permanent dev bond0
# A second interface on host1's bond loads the cables of the MLAG secondaries, switch-b2 and switch-a2. The layer2+3 hash
# takes the last bit of both MACs and both addresses, so an odd MAC with an even address uses eth2 toward host2 and back.
if [ "$n" = 11 ]; then
    # Replies arrive on the interface that sent the ping while the best route to host2 is bond0.
    echo 0 > /proc/sys/net/ipv4/conf/all/rp_filter
    echo 0 > /proc/sys/net/ipv4/conf/default/rp_filter
    ip link add via-secondaries link bond0 address 02:00:00:11:00:21 type macvlan mode bridge
    # The higher route metric keeps bond0 the route for host1's own replies.
    ip address add 10.110.0.22/24 dev via-secondaries metric 100
    ip link set via-secondaries up
    ip neigh replace 10.110.0.12 lladdr 02:00:00:11:00:12 nud permanent dev via-secondaries
else
    ip neigh replace 10.110.0.22 lladdr 02:00:00:11:00:21 nud permanent dev bond0
fi
# The unknown-unicast flood probe needs a fixed MAC for an address no host answers.
ip neigh replace 10.110.0.99 lladdr 02:00:00:11:00:99 nud permanent dev bond0
