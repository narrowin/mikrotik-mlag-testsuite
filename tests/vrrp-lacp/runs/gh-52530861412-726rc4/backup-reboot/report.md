# FAIL — backup-reboot

Reboot the VRRP backup and measure virtual MAC placement and traffic across local LACP bonds.

- Step Reboot the VRRP backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from bond-vrrp-primary

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | 7 at one ping every 100 ms | 0.624994 to 0.832037 s | fail |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the backup rejoins | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the backup rejoins | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of vrrp-backup

Reboot the VRRP backup · pass

- Uptime before dispatch was 61 s. The switch reported 6 s at +9.19909 s.
- Full lab state was pass at +21.5531 s, against a 180 s limit.

## Bridge host entries

**fail**
- switch1 · 384 samples across 4 steps, longest interval 0.500335 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the VRRP backup | bond-vrrp-primary | bond-vrrp-primary | 4 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | After the backup rejoins | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 191 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 7, ICMPv6 1, MNDP 14 |
| switch1:eth3 | 00:00:5e:00:01:14 | CDP 4, ICMPv6 3, LLDP 2, VRRP 1 |
| switch1:eth4 | 00:00:5e:00:01:14 | ARP 2, MNDP 4 |
| switch1:eth5 | 00:00:5e:00:01:14 | 0 |
| switch1:eth6 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 30.759737 to 31.264570 | switch1:eth3 #1 (local, between reads), switch1:eth3 #2 (local, between reads), switch1:eth3 #3 (local, between reads), switch1:eth3 #4 (local, between reads), switch1:eth3 #5 (local, between reads), switch1:eth3 #6 (local, between reads), switch1:eth3 #7 (local, between reads), switch1:eth3 #8 (local, between reads), switch1:eth3 #9 (local, between reads), switch1:eth3 #10 (local, between reads), switch1:eth4 #1 (local, between reads), switch1:eth4 #2 (local, between reads), switch1:eth4 #3 (local, between reads), switch1:eth4 #4 (local, between reads), switch1:eth4 #5 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 31.259833 to 31.764440 | switch1:eth1 #35 (local, between reads), switch1:eth1 #36 (local, between reads), switch1:eth1 #37 (local, between reads), switch1:eth2 #6 (local, between reads), switch1:eth2 #7 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 35.760739 to 36.265629 | switch1:eth4 #6 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 36.260847 to 36.765355 | switch1:eth1 #42 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.498666 | switch1:eth1 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.499781 | switch1:eth1 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.500975 | switch1:eth1 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.502069 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.503236 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.504367 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.505453 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.506639 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.507828 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.508668 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.509810 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.510898 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.512086 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.513209 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.514274 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.515477 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.516612 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.516754 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.517148 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.518240 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 26.677750 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 30.777894 | switch1:eth3 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 30.778070 | switch1:eth4 | 1 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 30.795277 | switch1:eth3 | 2 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | 0babd18ed43dca0b |
| 30.795741 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 86 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::1 type=136 | 7e4b56c0700ef9fd |
| 30.805279 | switch1:eth3 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 30.955309 | switch1:eth3 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 30.984937 | switch1:eth4 | 2 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 7ae402fad97c2481 |
| 30.984992 | switch1:eth4 | 3 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | a3392dc26959e521 |
| 30.985053 | switch1:eth3 | 5 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 30.985081 | switch1:eth3 | 6 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 30.985097 | switch1:eth3 | 7 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:87:1d:00 | 268016ec792ae2c8 |
| 30.987785 | switch1:eth4 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | ce261abf6f39a805 |
| 30.987821 | switch1:eth4 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 628bacd90a1e15c1 |
| 30.987876 | switch1:eth3 | 8 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 30.987899 | switch1:eth3 | 9 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 30.987921 | switch1:eth3 | 10 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:87:1d:00 | 268016ec792ae2c8 |
| 31.379407 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | c9d29c92dada3e7f |
| 31.379440 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 09cea8602e7358b8 |
| 31.379486 | switch1:eth1 | 35 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 31.379513 | switch1:eth1 | 36 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4e:93:00 | 3f53f21898765135 |
| 31.519457 | switch1:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 35.785007 | switch1:eth4 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 36.525186 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 52.601894 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 55cebf94b9db1aa6 |
| 52.601960 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | be5bfa406736f135 |
| 53.301669 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 61.388883 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 217d906d5a7e2573 |
| 61.388909 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | d1efaed2f1da7069 |
| 61.388943 | switch1:eth1 | 67 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 61.388971 | switch1:eth1 | 68 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4e:93:00 | 3f53f21898765135 |
| 79.925874 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 91.379473 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ae68c7b803289805 |
| 91.379509 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c7e75abaafc6f301 |
| 91.379556 | switch1:eth1 | 99 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 91.379597 | switch1:eth1 | 100 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4e:93:00 | 3f53f21898765135 |
| 106.549687 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 121.380686 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4794bd7a22e23085 |
| 121.380758 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3232b0549be17204 |
| 121.380870 | switch1:eth1 | 131 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 121.380908 | switch1:eth1 | 132 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4e:93:00 | 3f53f21898765135 |
| 133.173852 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 151.384137 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ab5f1b477f9764ed |
| 151.384155 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3b7f8c91e99a1cb2 |
| 151.384201 | switch1:eth1 | 163 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 151.384229 | switch1:eth1 | 164 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4e:93:00 | 3f53f21898765135 |
| 159.797707 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 181.385544 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 07d7fe1d48843fa2 |
| 181.385578 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 31ef5a2b8d46242a |
| 181.385608 | switch1:eth1 | 195 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 181.385637 | switch1:eth1 | 196 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4e:93:00 | 3f53f21898765135 |
| 186.421836 | switch1:eth2 | 25 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 392 samples, 0 unreachable, longest interval 0.500342 s.
- vrrp-backup · 378 samples, 2 unreachable, longest interval 5.49995 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.164 | test | backup-reboot started in lab vrrp-lacp |
| -0.567 | state | lab state before the test, try 1: pass |
| -0.535 | switch1 log | script,info networka backup-reboot start |
| -0.497 | vrrp-backup log | script,info networka backup-reboot start |
| -0.458 | vrrp-primary log | script,info networka backup-reboot start |
| -0.457 | switch log | marker 'networka backup-reboot start' written on switch1, vrrp-backup, vrrp-primary |
| -0.220 | state | check before the steps: pass |
| -0.220 | state | All three CHRs run the selected RouterOS build. pass |
| -0.220 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| -0.220 | state | Both members of each LACP bond can collect and distribute. pass |
| -0.220 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.220 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| -0.220 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.219 | vrrp-primary VRRP | master (read ended at -0.176 s) |
| -0.219 | vrrp-backup VRRP | backup (read ended at -0.176 s) |
| -0.057 | capture | started at host3:bond0 |
| -0.005 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:bond0 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.754 | quiet window | clean |
| 3.754 | state | watching bridge host entries on switch1 |
| 3.754 | step | Steady traffic |
| 3.754 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.760 s) |
| 13.755 | step | Reboot the VRRP backup |
| 13.859 | reboot | dispatching the reboot to vrrp-backup |
| 13.903 | reboot | vrrp-backup command returned: accepted |
| 14.281 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.282 s) |
| 20.281 | vrrp-backup VRRP | backup (read ended at 22.572 s) |
| 23.871 | recovery | full lab state after reboot of vrrp-backup: fail |
| 26.678 | switch1:eth2 ingress #4 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 29.669 | recovery | full lab state after reboot of vrrp-backup: fail |
| 30.778 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 30.778 | switch1:eth3 ingress #1 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 30.778 | switch1:eth4 ingress #1 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 30.781 | vrrp-backup VRRP | master (read ended at 30.814 s) |
| 30.795 | switch1:eth3 ingress #2 | ICMPv6 · src=:: dst=ff02::1:ff00:114 type=135 |
| 30.805 | switch1:eth3 ingress #3 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 30.955 | switch1:eth3 ingress #4 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 30.985 | switch1:eth4 ingress #2 | MNDP · src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 30.985 | switch1:eth4 ingress #3 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 30.985 | switch1:eth3 ingress #5 | CDP · device=vrrp-backup port=vrrp-lan |
| 30.985 | switch1:eth3 ingress #6 | CDP · device=vrrp-backup port=vrrp-lan |
| 30.985 | switch1:eth3 ingress #7 | LLDP · system=vrrp-backup chassis=52:54:00:87:1d:00 |
| 30.988 | switch1:eth4 ingress #4 | MNDP · src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 30.988 | switch1:eth4 ingress #5 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 30.988 | switch1:eth3 ingress #8 | CDP · device=vrrp-backup port=vrrp-lan |
| 30.988 | switch1:eth3 ingress #9 | CDP · device=vrrp-backup port=vrrp-lan |
| 30.988 | switch1:eth3 ingress #10 | LLDP · system=vrrp-backup chassis=52:54:00:87:1d:00 |
| 31.260 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 31.265 s) |
| 31.379 | switch1:eth2 ingress #6 | MNDP · src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 |
| 31.379 | switch1:eth2 ingress #7 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 |
| 31.379 | switch1:eth1 ingress #35 | CDP · device=vrrp-primary port=vrrp-lan |
| 31.380 | switch1:eth1 ingress #36 | LLDP · system=vrrp-primary chassis=52:54:00:4e:93:00 |
| 31.519 | switch1:eth1 ingress #37 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 31.520 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 31.760 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 31.764 s) |
| 31.781 | vrrp-backup VRRP | backup (read ended at 31.824 s) |
| 32.047 | vrrp-primary log | interface,warning uplink: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; 33:33:00:00:00:01 ETHERTYPE 0x86dd |
| 35.412 | recovery | full lab state after reboot of vrrp-backup: pass |
| 35.785 | switch1:eth4 ingress #6 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 35.877 | virtual-address | 7 pings lost at one ping every 100 ms, traffic stopped for 0.625 to 0.832 s, reply absent at source |
| 36.261 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 36.266 s) |
| 36.525 | switch1:eth1 ingress #42 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 36.761 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 36.765 s) |
| 45.412 | step | After the backup rejoins |
| 53.302 | switch1:eth2 ingress #10 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 79.926 | switch1:eth2 ingress #13 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 106.550 | switch1:eth2 ingress #16 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 133.174 | switch1:eth2 ingress #19 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 159.798 | switch1:eth2 ingress #22 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 165.413 | step | Final observation |
| 186.422 | switch1:eth2 ingress #25 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 195.413 | state | bridge host-entry sampling stopped |
| 195.414 | state | VRRP sampling stopped |
| 195.414 | steps | last step ended |
| 196.291 | state | check after the steps: pass |
| 196.291 | state | All three CHRs run the selected RouterOS build. pass |
| 196.291 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| 196.291 | state | Both members of each LACP bond can collect and distribute. pass |
| 196.291 | state | The primary owns the VRRP address and the backup is ready. pass |
| 196.291 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| 196.292 | streams | measurement ended; captures wait for final replies |
| 196.817 | stopped | captures and streams stopped |
| 196.852 | switch1 log | script,info networka backup-reboot end |
| 196.890 | vrrp-backup log | script,info networka backup-reboot end |
| 196.919 | vrrp-primary log | script,info networka backup-reboot end |
| 196.921 | switch log | marker 'networka backup-reboot end' written on switch1, vrrp-backup, vrrp-primary |
