#!/bin/sh
set -eu

# The host name gives the site VLAN and the host's last address byte.
case "$(hostname)" in
    dc1-traffic) site=110 host=16 peer=17 other=26 via_dist1=19 via_core1=15 ;;
    dc1-service) site=110 host=17 peer=16 via_dist1=19 ;;
    dc2-traffic) site=120 host=26 peer=27 other=16 via_dist1=29 via_core1=25 ;;
    dc2-service) site=120 host=27 peer=26 via_dist1=29 ;;
esac

# miimon 100 stops sending on a cut cable, lacp_rate fast matches the switches, and the fixed MAC keeps the bond's cable choice in every run.
ip link add bond0 address "02:00:00:42:00:$host" type bond mode 802.3ad miimon 100 lacp_rate fast
# A cable joins a bond only while it is down.
for cable in eth1 eth2; do
    ip link set "$cable" down
    ip link set "$cable" master bond0
done
ip address add "10.$site.0.$host/24" dev bond0
ip link set bond0 up
# Keep measured pings transmitting while an outage prevents ARP replies.
ip neigh replace "10.$site.0.$peer" lladdr "02:00:00:42:00:$peer" nud permanent dev bond0
ip neigh replace "10.$site.0.$via_dist1" lladdr "02:00:00:42:00:$via_dist1" nud permanent dev bond0

# A traffic host reaches the other site over VLAN 390 through the DCI.
case "$(hostname)" in
    *-traffic)
        ip link add link bond0 name vlan390 type vlan id 390
        ip address add "198.18.40.$host/24" dev vlan390
        ip link set vlan390 up
        ip neigh replace "198.18.40.$other" lladdr "02:00:00:42:00:$other" nud permanent dev vlan390
        # VRID 39 (0x27) in routeros.rsc has this virtual MAC on either firewall.
        ip neigh replace 198.18.40.1 lladdr 00:00:5e:00:01:27 nud permanent dev vlan390

        # The two interfaces below send the via streams. Every bond hashes on both MACs (layer-2). The service host,
        # the VRRP address and a firewall's own MAC (its last byte is 01) all end in an odd byte, so an odd MAC
        # here uses the first cable of every bond in both directions, and the even MAC of bond0 uses the second.
        # Each interface answers ARP only for its own address, so a firewall learns the MAC of each one.
        echo 1 > /proc/sys/net/ipv4/conf/all/arp_ignore
        # Replies arrive on the interface that sent the ping while the best route to the sender is bond0 or vlan390.
        echo 0 > /proc/sys/net/ipv4/conf/all/rp_filter
        echo 0 > /proc/sys/net/ipv4/conf/default/rp_filter
        # The higher route metric keeps bond0 and vlan390 the route for the host's own replies.
        ip link add via-dist1 link bond0 address "02:00:00:42:00:$via_dist1" type macvlan mode bridge
        ip address add "10.$site.0.$via_dist1/24" dev via-dist1 metric 100
        ip link set via-dist1 up
        ip neigh replace "10.$site.0.$peer" lladdr "02:00:00:42:00:$peer" nud permanent dev via-dist1
        ip link add via-core1 link vlan390 address "02:00:00:42:00:$via_core1" type macvlan mode bridge
        ip address add "198.18.40.$via_core1/24" dev via-core1 metric 100
        ip link set via-core1 up
        ip neigh replace 198.18.40.1 lladdr 00:00:5e:00:01:27 nud permanent dev via-core1
        # The dc2 firewall's own MAC changes with every deployment, so its neighbour entry is learned. Keep it
        # valid for at least 30 minutes, longer than a test, so an outage cannot make it fail and stop the pings.
        for interface in vlan390 via-core1; do
            echo 3600000 > "/proc/sys/net/ipv4/neigh/$interface/base_reachable_time_ms"
        done
        ;;
esac
