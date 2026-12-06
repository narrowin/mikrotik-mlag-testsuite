/interface bridge
add name=lan protocol-mode=none
/interface bridge port
add bridge=lan interface=ether2
/interface vrrp
add name=vrrp-lan interface=lan vrid=54 version=3 v3-protocol=ipv4 priority=150 interval=1s preemption-mode=yes
/ip address
add address=192.0.2.1/24 interface=lan
add address=192.0.2.254/32 interface=vrrp-lan network=192.0.2.254
add address=198.51.100.1/24 interface=ether3
/ip firewall nat
add chain=srcnat action=src-nat src-address=192.0.2.0/24 out-interface=ether3 to-addresses=198.51.100.1
