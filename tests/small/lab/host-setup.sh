#!/bin/sh
set -eu

# Host N is the node hostN.
n=$(hostname)
n=${n#host}

# miimon 100 stops sending on a cut cable, lacp_rate fast matches the switches, and the fixed MAC keeps the bond's cable choice in every run.
# COUPLED_CONTROL, set to off in Small strict only, makes the bond stop sending when the partner stops collecting.
ip link add bond0 address "02:00:00:00:00:0$n" type bond mode 802.3ad miimon 100 lacp_rate fast${COUPLED_CONTROL:+ coupled_control $COUPLED_CONTROL}
# A cable joins a bond only while it is down.
for cable in eth1 eth2; do
    ip link set "$cable" down
    ip link set "$cable" master bond0
done
ip address add "10.0.10.$n/24" dev bond0
ip link set bond0 up
# SHARED_MAC, set to yes in Small shared MAC only, gives host2 a second interface with host1's MAC,
# so both switches see that MAC on two MLAG bonds.
if [ "${SHARED_MAC:-}" = yes ] && [ "$n" = 2 ]; then
    ip link add shared-mac link bond0 address 02:00:00:00:00:01 type macvlan mode bridge
    ip address add 10.0.10.12/24 dev shared-mac
    ip link set shared-mac up
fi
