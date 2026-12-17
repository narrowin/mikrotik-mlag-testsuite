# Guest ether1 is management. The provider WAN and outer WireGuard sockets use main.
/interface wireguard
add name=wg-acme-a mtu=1420 listen-port=51820 private-key="@ACMEHUBA_PRIVATE@"
add name=wg-northstar-a mtu=1420 listen-port=51830 private-key="@NORTHSTARHUBA_PRIVATE@"
/interface wireguard peers
add interface=wg-acme-a public-key="@ACMESITEA_PUBLIC@" endpoint-address=192.0.2.18 endpoint-port=51820 allowed-address=10.251.0.2/32,192.168.50.0/24 persistent-keepalive=15s
add interface=wg-northstar-a public-key="@NORTHSTARSITEA_PUBLIC@" endpoint-address=192.0.2.18 endpoint-port=51830 allowed-address=10.251.2.2/32,192.168.50.0/24 persistent-keepalive=15s
/interface vlan
add name=acme-ingress interface=ether2 vlan-id=110 mtu=1370
add name=northstar-ingress interface=ether2 vlan-id=120 mtu=1370
/ip vrf
add name=acme interfaces=acme-ingress,wg-acme-a place-before=[find where name=main]
add name=northstar interfaces=northstar-ingress,wg-northstar-a place-before=[find where name=main]
/ip address
add address=192.0.2.2/30 interface=ether3
add address=10.250.1.2/30 interface=acme-ingress
add address=10.251.0.1/30 interface=wg-acme-a
add address=10.250.2.2/30 interface=northstar-ingress
add address=10.251.2.1/30 interface=wg-northstar-a
/ip route
add dst-address=192.0.2.18/32 gateway=192.0.2.1 routing-table=main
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
/routing bfd configuration
add vrf=acme interfaces=acme-ingress,wg-acme-a min-tx=150ms min-rx=150ms multiplier=3
add vrf=northstar interfaces=northstar-ingress,wg-northstar-a min-tx=150ms min-rx=150ms multiplier=3
/routing filter rule
add chain=acme-ingress-in rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-site-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-ingress-out rule="if (dst == 192.168.50.0/24) { accept; }"
add chain=acme-site-in rule="if (dst == 192.168.50.0/24) { accept; }"
add chain=northstar-ingress-in rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-site-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-ingress-out rule="if (dst == 192.168.50.0/24) { accept; }"
add chain=northstar-site-in rule="if (dst == 192.168.50.0/24) { accept; }"
/routing bgp instance
add name=acme as=65011 router-id=10.255.0.11
add name=northstar as=65011 router-id=10.255.1.11
/routing bgp connection
add name=acme-ingress instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.250.1.2 remote.address=10.250.1.1 remote.as=65010 use-bfd=yes input.filter=acme-ingress-in output.filter-chain=acme-ingress-out
add name=acme-site instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.251.0.1 remote.address=10.251.0.2 remote.as=65012 use-bfd=yes input.filter=acme-site-in output.filter-chain=acme-site-out
add name=northstar-ingress instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.250.2.2 remote.address=10.250.2.1 remote.as=65010 use-bfd=yes input.filter=northstar-ingress-in output.filter-chain=northstar-ingress-out
add name=northstar-site instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.251.2.1 remote.address=10.251.2.2 remote.as=65012 use-bfd=yes input.filter=northstar-site-in output.filter-chain=northstar-site-out
