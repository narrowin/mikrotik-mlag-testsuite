#!/bin/sh
set -eu

# Host N is the node hostN and uses 1N as its address and MAC suffix.
n=$(hostname)
n=1${n#host}

# miimon 100 stops sending on a cut cable and lacp_rate fast matches the switches.
# The default MACs and addresses use the primary path. The strict labs can set host1 to .10
# to select the secondary path with the same links, MACs and layer2+3 hash.
ip link add bond0 address "02:00:00:11:00:$n" type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer2+3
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
# The unknown-unicast flood probe needs a fixed MAC for an address no host answers.
ip neigh replace 10.110.0.99 lladdr 02:00:00:11:00:99 nud permanent dev bond0
