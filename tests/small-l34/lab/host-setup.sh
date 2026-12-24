#!/bin/sh
set -eu

# Host N is the node hostN.
n=$(hostname)
n=${n#host}

# miimon 100 stops sending on a cut cable and lacp_rate fast matches the switches.
# layer3+4 hashes on addresses and ports, or on the ICMP identifier of a ping, so the streams of one host pair can use both cables.
ip link add bond0 address "02:00:00:00:00:0$n" type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer3+4
# A cable joins a bond only while it is down. eth1 joins first: the hash numbers the members in the order they join.
for cable in eth1 eth2; do
    ip link set "$cable" down
    ip link set "$cable" master bond0
done
ip address add "10.0.10.$n/24" dev bond0
ip link set bond0 up
