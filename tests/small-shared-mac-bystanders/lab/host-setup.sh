#!/bin/sh
set -eu

sh /lab/small-host-setup.sh
[ "${SHARED_MAC_HOST1_MACVLAN:-no}" = yes ] || exit 0

shared_mac=02:00:00:00:00:01
case "$(hostname)" in
    host1)
        # Keep LACP running under a different MAC when the data sender stops.
        ip address del 10.0.10.1/24 dev bond0
        ip link set dev bond0 address 02:00:00:00:01:01
        ip link add shared-mac link bond0 address "$shared_mac" type macvlan mode bridge
        if [ -e /proc/sys/net/ipv6/conf/shared-mac/disable_ipv6 ]; then
            echo 1 > /proc/sys/net/ipv6/conf/shared-mac/disable_ipv6
        fi
        ip address add 10.0.10.1/24 dev shared-mac
        ip link set dev shared-mac up
        ip neigh replace 10.0.10.3 lladdr 02:00:00:00:00:03 nud permanent dev shared-mac
        ;;
    host3)
        # Keep address resolution from restarting data traffic from host1.
        ip neigh replace 10.0.10.1 lladdr "$shared_mac" nud permanent dev bond0
        ;;
esac
