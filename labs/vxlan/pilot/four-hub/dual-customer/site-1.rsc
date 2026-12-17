# Guest ether1 is management. The provider WAN and outer WireGuard sockets use main.
/interface wireguard
add name=wg-acme-a mtu=1420 listen-port=51820 private-key="@ACMESITEA_PRIVATE@"
add name=wg-acme-b mtu=1420 listen-port=51821 private-key="@ACMESITEB_PRIVATE@"
add name=wg-northstar-a mtu=1420 listen-port=51830 private-key="@NORTHSTARSITEA_PRIVATE@"
add name=wg-northstar-b mtu=1420 listen-port=51831 private-key="@NORTHSTARSITEB_PRIVATE@"
/interface wireguard peers
add interface=wg-acme-a public-key="@ACMEHUBA_PUBLIC@" endpoint-address=192.0.2.2 endpoint-port=51820 allowed-address=10.251.0.1/32,10.10.1.0/24 persistent-keepalive=15s
add interface=wg-acme-b public-key="@ACMEHUBB_PUBLIC@" endpoint-address=192.0.2.6 endpoint-port=51821 allowed-address=10.251.0.5/32,10.10.1.0/24 persistent-keepalive=15s
add interface=wg-northstar-a public-key="@NORTHSTARHUBA_PUBLIC@" endpoint-address=192.0.2.2 endpoint-port=51830 allowed-address=10.251.2.1/32,10.10.1.0/24 persistent-keepalive=15s
add interface=wg-northstar-b public-key="@NORTHSTARHUBB_PUBLIC@" endpoint-address=192.0.2.6 endpoint-port=51831 allowed-address=10.251.2.5/32,10.10.1.0/24 persistent-keepalive=15s
/ip vrf
add name=acme interfaces=ether3,wg-acme-a,wg-acme-b place-before=[find where name=main]
add name=northstar interfaces=ether4,wg-northstar-a,wg-northstar-b place-before=[find where name=main]
/ip address
add address=192.0.2.18/30 interface=ether2
add address=192.168.50.1/24 interface=ether3
add address=10.251.0.2/30 interface=wg-acme-a
add address=10.251.0.6/30 interface=wg-acme-b
add address=192.168.50.1/24 interface=ether4
add address=10.251.2.2/30 interface=wg-northstar-a
add address=10.251.2.6/30 interface=wg-northstar-b
/ip route
add dst-address=192.0.2.2/32 gateway=192.0.2.17 routing-table=main
add dst-address=192.0.2.6/32 gateway=192.0.2.17 routing-table=main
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
add chain=forward src-address=10.10.1.0/24 dst-address=192.168.50.0/24 action=accept
add chain=forward src-address=192.168.50.0/24 dst-address=10.10.1.0/24 action=accept
add chain=forward action=drop
/routing bfd configuration
add vrf=acme interfaces=wg-acme-a,wg-acme-b min-tx=150ms min-rx=150ms multiplier=3
add vrf=northstar interfaces=wg-northstar-a,wg-northstar-b min-tx=150ms min-rx=150ms multiplier=3
/ip firewall address-list
add list=acme-local address=192.168.50.0/24
add list=northstar-local address=192.168.50.0/24
/routing filter rule
add chain=acme-a-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 200; accept; }"
add chain=acme-a-out rule="if (dst == 192.168.50.0/24) { accept; }"
add chain=acme-b-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 100; accept; }"
add chain=acme-b-out rule="if (dst == 192.168.50.0/24) { accept; }"
add chain=northstar-a-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 200; accept; }"
add chain=northstar-a-out rule="if (dst == 192.168.50.0/24) { accept; }"
add chain=northstar-b-in rule="if (dst == 10.10.1.0/24) { set bgp-local-pref 100; accept; }"
add chain=northstar-b-out rule="if (dst == 192.168.50.0/24) { accept; }"
/routing bgp instance
add name=acme as=65012 router-id=10.255.0.21
add name=northstar as=65012 router-id=10.255.1.21
/routing bgp connection
add name=acme-a instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.251.0.2 remote.address=10.251.0.1 remote.as=65011 use-bfd=yes input.filter=acme-a-in output.filter-chain=acme-a-out output.network=acme-local
add name=acme-b instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.251.0.6 remote.address=10.251.0.5 remote.as=65011 use-bfd=yes input.filter=acme-b-in output.filter-chain=acme-b-out output.network=acme-local
add name=northstar-a instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.251.2.2 remote.address=10.251.2.1 remote.as=65011 use-bfd=yes input.filter=northstar-a-in output.filter-chain=northstar-a-out output.network=northstar-local
add name=northstar-b instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.251.2.6 remote.address=10.251.2.5 remote.as=65011 use-bfd=yes input.filter=northstar-b-in output.filter-chain=northstar-b-out output.network=northstar-local
