#!/bin/sh
set -eu

# Host N is the node hostN and uses 1N as its address and MAC suffix.
n=$(hostname)
n=1${n#host}

if [ "$n" = 11 ]; then
    # Host1 has one cable, to the access switch.
    port=eth1
    ip link set eth1 address "02:00:00:21:00:$n"
else
    # miimon 100 stops sending on a cut cable, lacp_rate fast matches the switches, and the fixed MAC keeps the bond's cable choice in every run.
    port=bond0
    ip link add bond0 address "02:00:00:21:00:$n" type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer2+3
    # A cable joins a bond only while it is down.
    for cable in eth1 eth2; do
        ip link set "$cable" down
        ip link set "$cable" master bond0
        ip link set "$cable" up
    done
fi
ip address add "10.110.0.$n/24" dev "$port"
ip link set "$port" up
if [ "$n" = 11 ]; then
    # Each interface answers ARP only for its own address and sends its own address in ARP requests,
    # so host2 learns the MAC of each interface below and host1's own address keeps eth1's MAC.
    echo 1 > /proc/sys/net/ipv4/conf/all/arp_ignore
    echo 2 > /proc/sys/net/ipv4/conf/all/arp_announce
    # Replies arrive on the interface that sent the ping while the best route to host2 is eth1.
    echo 0 > /proc/sys/net/ipv4/conf/all/rp_filter
    echo 0 > /proc/sys/net/ipv4/conf/default/rp_filter
    # Two more interfaces on host1's cable give one stream through each MLAG peer. The access switch
    # uplink hashes on both MACs (layer-2) and host2 on MACs and addresses (layer2+3), so an even MAC
    # with an even address uses switch1 in both directions and an odd MAC with an even address uses
    # switch2. eth1 itself, MAC 11 and address 11, goes to host2 through switch2 and back through switch1.
    for interface in via-switch1:20:20 via-switch2:21:22; do
        name=${interface%%:*}
        mac=${interface#*:}
        mac=${mac%%:*}
        address=${interface##*:}
        ip link add "$name" link eth1 address "02:00:00:21:00:$mac" type macvlan mode bridge
        # The higher route metric keeps eth1 the route for host1's own replies.
        ip address add "10.110.0.$address/24" dev "$name" metric 100
        ip link set "$name" up
    done
fi
if [ "$port" = bond0 ]; then
    # The unknown-unicast flood probe needs a fixed MAC for an address no host answers.
    ip neigh replace 10.110.0.99 lladdr 02:00:00:21:00:99 nud permanent dev bond0
fi
