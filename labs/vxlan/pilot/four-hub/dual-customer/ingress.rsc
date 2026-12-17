# Guest ether1 is management. The provider WAN and outer WireGuard sockets use main.
/interface vlan
add name=acme-central interface=ether2 vlan-id=110 mtu=1370
add name=acme-a interface=ether3 vlan-id=110 mtu=1370
add name=acme-b interface=ether4 vlan-id=110 mtu=1370
add name=acme-c interface=ether5 vlan-id=110 mtu=1370
add name=acme-d interface=ether6 vlan-id=110 mtu=1370
add name=northstar-central interface=ether2 vlan-id=120 mtu=1370
add name=northstar-a interface=ether3 vlan-id=120 mtu=1370
add name=northstar-b interface=ether4 vlan-id=120 mtu=1370
add name=northstar-c interface=ether5 vlan-id=120 mtu=1370
add name=northstar-d interface=ether6 vlan-id=120 mtu=1370
/ip vrf
add name=acme interfaces=acme-central,acme-a,acme-b,acme-c,acme-d place-before=[find where name=main]
add name=northstar interfaces=northstar-central,northstar-a,northstar-b,northstar-c,northstar-d place-before=[find where name=main]
/ip address
add address=10.10.1.1/24 interface=acme-central
add address=10.250.1.1/30 interface=acme-a
add address=10.250.1.5/30 interface=acme-b
add address=10.250.1.9/30 interface=acme-c
add address=10.250.1.13/30 interface=acme-d
add address=10.10.1.1/24 interface=northstar-central
add address=10.250.2.1/30 interface=northstar-a
add address=10.250.2.5/30 interface=northstar-b
add address=10.250.2.9/30 interface=northstar-c
add address=10.250.2.13/30 interface=northstar-d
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
add vrf=acme interfaces=acme-a,acme-b,acme-c,acme-d min-tx=150ms min-rx=150ms multiplier=3
add vrf=northstar interfaces=northstar-a,northstar-b,northstar-c,northstar-d min-tx=150ms min-rx=150ms multiplier=3
/ip firewall address-list
add list=acme-local address=10.10.1.0/24
add list=northstar-local address=10.10.1.0/24
/routing filter rule
add chain=acme-a-in rule="if (dst == 192.168.50.0/24) { set bgp-local-pref 200; accept; }"
add chain=acme-a-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-b-in rule="if (dst == 192.168.50.0/24) { set bgp-local-pref 100; accept; }"
add chain=acme-b-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-c-in rule="if (dst == 192.168.51.0/24) { set bgp-local-pref 200; accept; }"
add chain=acme-c-in rule="if (dst == 10.20.60.0/24) { set bgp-local-pref 200; accept; }"
add chain=acme-c-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=acme-d-in rule="if (dst == 192.168.51.0/24) { set bgp-local-pref 100; accept; }"
add chain=acme-d-in rule="if (dst == 10.20.60.0/24) { set bgp-local-pref 100; accept; }"
add chain=acme-d-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-a-in rule="if (dst == 192.168.50.0/24) { set bgp-local-pref 200; accept; }"
add chain=northstar-a-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-b-in rule="if (dst == 192.168.50.0/24) { set bgp-local-pref 100; accept; }"
add chain=northstar-b-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-c-in rule="if (dst == 192.168.51.0/24) { set bgp-local-pref 200; accept; }"
add chain=northstar-c-out rule="if (dst == 10.10.1.0/24) { accept; }"
add chain=northstar-d-in rule="if (dst == 192.168.51.0/24) { set bgp-local-pref 100; accept; }"
add chain=northstar-d-out rule="if (dst == 10.10.1.0/24) { accept; }"
/routing bgp instance
add name=acme as=65010 router-id=10.255.0.10
add name=northstar as=65010 router-id=10.255.1.10
/routing bgp connection
add name=acme-a instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.250.1.1 remote.address=10.250.1.2 remote.as=65011 use-bfd=yes input.filter=acme-a-in output.filter-chain=acme-a-out output.network=acme-local
add name=acme-b instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.250.1.5 remote.address=10.250.1.6 remote.as=65011 use-bfd=yes input.filter=acme-b-in output.filter-chain=acme-b-out output.network=acme-local
add name=acme-c instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.250.1.9 remote.address=10.250.1.10 remote.as=65011 use-bfd=yes input.filter=acme-c-in output.filter-chain=acme-c-out output.network=acme-local
add name=acme-d instance=acme vrf=acme routing-table=acme local.role=ebgp local.address=10.250.1.13 remote.address=10.250.1.14 remote.as=65011 use-bfd=yes input.filter=acme-d-in output.filter-chain=acme-d-out output.network=acme-local
add name=northstar-a instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.250.2.1 remote.address=10.250.2.2 remote.as=65011 use-bfd=yes input.filter=northstar-a-in output.filter-chain=northstar-a-out output.network=northstar-local
add name=northstar-b instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.250.2.5 remote.address=10.250.2.6 remote.as=65011 use-bfd=yes input.filter=northstar-b-in output.filter-chain=northstar-b-out output.network=northstar-local
add name=northstar-c instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.250.2.9 remote.address=10.250.2.10 remote.as=65011 use-bfd=yes input.filter=northstar-c-in output.filter-chain=northstar-c-out output.network=northstar-local
add name=northstar-d instance=northstar vrf=northstar routing-table=northstar local.role=ebgp local.address=10.250.2.13 remote.address=10.250.2.14 remote.as=65011 use-bfd=yes input.filter=northstar-d-in output.filter-chain=northstar-d-out output.network=northstar-local
