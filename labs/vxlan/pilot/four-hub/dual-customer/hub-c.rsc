# Guest ether1 is management. The provider WAN and outer WireGuard sockets use main.
/interface wireguard
add name=wg-acme-c mtu=1420 listen-port=51822 private-key="@ACMEHUBC_PRIVATE@"
add name=wg-northstar-c mtu=1420 listen-port=51832 private-key="@NORTHSTARHUBC_PRIVATE@"
/interface wireguard peers
add interface=wg-acme-c public-key="@ACMESITEC_PUBLIC@" endpoint-address=192.0.2.22 endpoint-port=51822 allowed-address=10.251.1.2/32,192.168.51.0/24,10.20.60.0/24 persistent-keepalive=15s
add interface=wg-northstar-c public-key="@NORTHSTARSITEC_PUBLIC@" endpoint-address=192.0.2.22 endpoint-port=51832 allowed-address=10.251.3.2/32,192.168.51.0/24 persistent-keepalive=15s
/interface vlan
add name=acme-ingress interface=ether2 vlan-id=110 mtu=1370
add name=northstar-ingress interface=ether2 vlan-id=120 mtu=1370
/ip vrf
add name=acme interfaces=acme-ingress,wg-acme-c place-before=[find where name=main]
add name=northstar interfaces=northstar-ingress,wg-northstar-c place-before=[find where name=main]
/ip address
add address=192.0.2.10/30 interface=ether3
add address=10.250.1.10/30 interface=acme-ingress
add address=10.251.1.1/30 interface=wg-acme-c
add address=10.250.2.10/30 interface=northstar-ingress
add address=10.251.3.1/30 interface=wg-northstar-c
/ip route
add dst-address=192.0.2.22/32 gateway=192.0.2.9 routing-table=main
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
add vrf=acme interfaces=acme-ingress,wg-acme-c min-tx=150ms min-rx=150ms multiplier=3
add vrf=northstar interfaces=northstar-ingress,wg-northstar-c min-tx=150ms min-rx=150ms multiplier=3
/routing filter rule
add chain=acme-ingress-in rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-site-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-ingress-out rule="if (dst == 192.168.51.0/24) { accept; }"
add chain=acme-site-in rule="if (dst == 192.168.51.0/24) { accept; }"
add chain=acme-ingress-out rule="if (dst == 10.20.60.0/24) { accept; }"
add chain=acme-site-in rule="if (dst == 10.20.60.0/24) { accept; }"
add chain=northstar-ingress-in rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-site-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-ingress-out rule="if (dst == 192.168.51.0/24) { accept; }"
add chain=northstar-site-in rule="if (dst == 192.168.51.0/24) { accept; }"
/routing bgp instance
add name=acme as=65011 router-id=10.255.0.13
add name=northstar as=65011 router-id=10.255.1.13
/routing bgp connection
add name=acme-ingress instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.250.1.10 remote.address=10.250.1.9 remote.as=65010 use-bfd=yes input.filter=acme-ingress-in output.filter-chain=acme-ingress-out
add name=acme-site instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.251.1.1 remote.address=10.251.1.2 remote.as=65013 use-bfd=yes input.filter=acme-site-in output.filter-chain=acme-site-out
add name=northstar-ingress instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.250.2.10 remote.address=10.250.2.9 remote.as=65010 use-bfd=yes input.filter=northstar-ingress-in output.filter-chain=northstar-ingress-out
add name=northstar-site instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.251.3.1 remote.address=10.251.3.2 remote.as=65013 use-bfd=yes input.filter=northstar-site-in output.filter-chain=northstar-site-out
