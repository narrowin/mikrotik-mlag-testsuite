# Guest ether1 is management. The provider WAN and outer WireGuard sockets use main.
/interface wireguard
add name=wg-acme-c mtu=1420 listen-port=51822 private-key="@ACMESITEC_PRIVATE@"
add name=wg-acme-d mtu=1420 listen-port=51823 private-key="@ACMESITED_PRIVATE@"
add name=wg-northstar-c mtu=1420 listen-port=51832 private-key="@NORTHSTARSITEC_PRIVATE@"
add name=wg-northstar-d mtu=1420 listen-port=51833 private-key="@NORTHSTARSITED_PRIVATE@"
/interface wireguard peers
add interface=wg-acme-c public-key="@ACMEHUBC_PUBLIC@" endpoint-address=192.0.2.10 endpoint-port=51822 allowed-address=10.251.1.1/32,10.10.1.0/24 persistent-keepalive=15s
add interface=wg-acme-d public-key="@ACMEHUBD_PUBLIC@" endpoint-address=192.0.2.14 endpoint-port=51823 allowed-address=10.251.1.5/32,10.10.1.0/24 persistent-keepalive=15s
add interface=wg-northstar-c public-key="@NORTHSTARHUBC_PUBLIC@" endpoint-address=192.0.2.10 endpoint-port=51832 allowed-address=10.251.3.1/32,10.10.1.0/24 persistent-keepalive=15s
add interface=wg-northstar-d public-key="@NORTHSTARHUBD_PUBLIC@" endpoint-address=192.0.2.14 endpoint-port=51833 allowed-address=10.251.3.5/32,10.10.1.0/24 persistent-keepalive=15s
/ip vrf
add name=acme interfaces=ether3,ether5,wg-acme-c,wg-acme-d place-before=[find where name=main]
add name=northstar interfaces=ether4,wg-northstar-c,wg-northstar-d place-before=[find where name=main]
/ip address
add address=192.0.2.22/30 interface=ether2
add address=192.168.51.1/24 interface=ether5
add address=10.20.60.1/24 interface=ether3
add address=10.251.1.2/30 interface=wg-acme-c
add address=10.251.1.6/30 interface=wg-acme-d
add address=192.168.51.1/24 interface=ether4
add address=10.251.3.2/30 interface=wg-northstar-c
add address=10.251.3.6/30 interface=wg-northstar-d
/ip route
add dst-address=192.0.2.10/32 gateway=192.0.2.21 routing-table=main
add dst-address=192.0.2.14/32 gateway=192.0.2.21 routing-table=main
# RouterOS creates the VRF routing tables asynchronously.
{
    :local attempts 0
    :while (([:len [/routing table find where name=acme]] = 0) || ([:len [/routing table find where name=northstar]] = 0)) do={
        :if ($attempts >= 100) do={ :error "Customer routing tables did not appear" }
        :delay 100ms
        :set attempts ($attempts + 1)
    }
}
# Customer address and port tuples overlap in the dedicated lab.
/ip firewall connection tracking
set enabled=no
/ip firewall filter
add chain=forward src-address=10.10.1.0/24 dst-address=192.168.51.0/24 action=accept
add chain=forward src-address=192.168.51.0/24 dst-address=10.10.1.0/24 action=accept
add chain=forward src-address=10.10.1.0/24 dst-address=10.20.60.0/24 action=accept
add chain=forward src-address=10.20.60.0/24 dst-address=10.10.1.0/24 action=accept
add chain=forward action=drop
/routing bfd configuration
add vrf=acme interfaces=wg-acme-c,wg-acme-d min-tx=150ms min-rx=150ms multiplier=3
add vrf=northstar interfaces=wg-northstar-c,wg-northstar-d min-tx=150ms min-rx=150ms multiplier=3
/ip firewall address-list
add list=acme-local address=192.168.51.0/24
add list=acme-local address=10.20.60.0/24
add list=northstar-local address=192.168.51.0/24
/routing filter rule
add chain=acme-c-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 200; accept; }"
add chain=acme-c-out rule="if (dst == 192.168.51.0/24) { accept; }"
add chain=acme-c-out rule="if (dst == 10.20.60.0/24) { accept; }"
add chain=acme-d-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 100; accept; }"
add chain=acme-d-out rule="if (dst == 192.168.51.0/24) { accept; }"
add chain=acme-d-out rule="if (dst == 10.20.60.0/24) { accept; }"
add chain=northstar-c-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 200; accept; }"
add chain=northstar-c-out rule="if (dst == 192.168.51.0/24) { accept; }"
add chain=northstar-d-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 100; accept; }"
add chain=northstar-d-out rule="if (dst == 192.168.51.0/24) { accept; }"
/routing bgp instance
add name=acme as=65013 router-id=10.255.0.22
add name=northstar as=65013 router-id=10.255.1.22
/routing bgp connection
add name=acme-c instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.251.1.2 remote.address=10.251.1.1 remote.as=65011 use-bfd=yes input.filter=acme-c-in output.filter-chain=acme-c-out output.network=acme-local
add name=acme-d instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.251.1.6 remote.address=10.251.1.5 remote.as=65011 use-bfd=yes input.filter=acme-d-in output.filter-chain=acme-d-out output.network=acme-local
add name=northstar-c instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.251.3.2 remote.address=10.251.3.1 remote.as=65011 use-bfd=yes input.filter=northstar-c-in output.filter-chain=northstar-c-out output.network=northstar-local
add name=northstar-d instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.251.3.6 remote.address=10.251.3.5 remote.as=65011 use-bfd=yes input.filter=northstar-d-in output.filter-chain=northstar-d-out output.network=northstar-local
