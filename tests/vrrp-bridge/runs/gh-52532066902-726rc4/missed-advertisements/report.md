# FAIL — missed-advertisements

Check whether a 5 s interruption toward the backup produces a late gratuitous ARP without MLAG or LACP.

- Not valid: virtual-address delivered 32 pings or more in the quiet window at one ping every 100 ms, none lost or duplicated.
- Step Interrupt reception at the backup is fail.
- Step Restore reception at the backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from ether2

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 14 at one ping every 100 ms | 0.936001 to 1.14401 s | fail |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.312036 to 0.520014 s | fail |
| Restore reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for later changes | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for later changes | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · error

- host3:eth1 → 10.0.20.254 · 3 pings lost in total at one ping every 100 ms, longest measured outage 0.208025 to 0.415218 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Bridge host entries

**fail**
- switch1 · 122 samples across 4 steps, longest interval 0.500303 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Interrupt reception at the backup | ether2 | ether3 | 3 | 0 | 3 |
| switch1 | 00:00:5e:00:01:14 | Restore reception at the backup | ether2 | ether2 | 3 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | Check for later changes | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 2, CDP 3, ICMPv6 1, LLDP 3, MNDP 6, VRRP 61 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 2, CDP 4, ICMPv6 7, LLDP 2, MNDP 4, VRRP 3 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 16.714314 to 17.217902 | switch1:eth2 #2 (local, between reads), switch1:eth2 #3 (local, between reads), switch1:eth2 #4 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 17.214424 to 17.717608 | switch1:eth1 #33 (local, between reads), switch1:eth1 #34 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 17.714533 to 18.218075 | switch1:eth2 #11 (local, between reads), switch1:eth2 #12 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 19.214879 to 19.718640 | switch1:eth1 #36 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 21.715478 to 22.219267 | switch1:eth2 #23 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 22.215610 to 22.719035 | switch1:eth1 #39 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 3.909209 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9379821f6d2d87cc |
| 3.909217 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | b611c8cc0ab444de |
| 3.909232 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 3.909236 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:d1:fc:00 | 71bdc62b40014188 |
| 4.417843 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.418917 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.420098 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.420878 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.421983 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.423249 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.424246 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.425420 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.426636 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.427725 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.428948 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.430020 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.430947 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.031595 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 17.031643 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 17.059543 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.232794 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 20b0ec4913fca9a5 |
| 17.232817 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 203e888670a7302c |
| 17.232839 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 17.232844 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 17.232874 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:d1:b6:00 | 8162841aa203de0c |
| 17.399600 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | 50ec6617c2253e38 |
| 17.400041 | switch1:eth1 | 33 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 86 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::1 type=136 | 7e4b56c0700ef9fd |
| 17.432740 | switch1:eth1 | 34 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.779549 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 18.033353 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.419740 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.434441 | switch1:eth1 | 35 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.449563 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.620444 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 52c0e3727ef96afa |
| 18.620461 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | bd96268a6e810566 |
| 18.620478 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 18.620483 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 18.620497 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:d1:b6:00 | f243c05bf5eec040 |
| 18.789547 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 19.030932 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 19.139562 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 19.431766 | switch1:eth1 | 36 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.433028 | switch1:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.434042 | switch1:eth1 | 38 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.035071 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 22.435221 | switch1:eth1 | 39 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.436418 | switch1:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 24.426806 | switch1:eth1 | 41 | 00:00:5e:00:01:14 | aa:c1:ab:c7:ee:80 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c7:ee:80 | 4b69fd27656a2a3d |
| 33.906835 | switch1:eth1 | 52 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 56ea5ef13f2a0b41 |
| 33.906849 | switch1:eth1 | 53 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 25008dde48943e1e |
| 33.906856 | switch1:eth1 | 54 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.906863 | switch1:eth1 | 55 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:d1:fc:00 | 71bdc62b40014188 |
| 48.490842 | switch1:eth1 | 71 | 00:00:5e:00:01:14 | aa:c1:ab:c7:ee:80 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c7:ee:80 | 4b69fd27656a2a3d |
| 63.904735 | switch1:eth1 | 87 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | cd1aa8dca08052cf |
| 63.904743 | switch1:eth1 | 88 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | a1b5fe855fbe2475 |
| 63.904749 | switch1:eth1 | 89 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.904755 | switch1:eth1 | 90 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:d1:fc:00 | 71bdc62b40014188 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 130 samples, 0 unreachable, longest interval 0.500152 s.
- vrrp-backup · 130 samples, 0 unreachable, longest interval 0.500164 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.322 | test | missed-advertisements started in lab vrrp-bridge |
| -0.680 | state | lab state before the test, try 1: pass |
| -0.645 | switch1 log | script,info networka missed-advertisements start |
| -0.606 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.570 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.561 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.262 | state | check before the steps: pass |
| -0.262 | state | All three CHRs run the selected RouterOS build. pass |
| -0.262 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.262 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.262 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| -0.262 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| -0.262 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.261 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.261 | vrrp-primary VRRP | master (read ended at -0.228 s) |
| -0.261 | vrrp-backup VRRP | backup (read ended at -0.233 s) |
| -0.106 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.122 | virtual-address | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, reply absent at source |
| 3.710 | quiet window | clean |
| 3.711 | state | watching bridge host entries on switch1 |
| 3.711 | step | Steady traffic |
| 3.711 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.715 s) |
| 13.711 | step | Interrupt reception at the backup |
| 13.720 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.728 | fault | read back the rule for switch1:eth2 |
| 17.030 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 17.032 | switch1:eth2 ingress #2 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 17.032 | switch1:eth2 ingress #3 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 17.058 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 17.060 | switch1:eth2 ingress #4 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.214 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 17.218 s) |
| 17.240 | vrrp-backup VRRP | master (read ended at 17.283 s) |
| 17.400 | switch1:eth1 ingress #33 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::1 type=136 |
| 17.433 | switch1:eth1 ingress #34 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 17.715 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 17.718 s) |
| 17.780 | switch1:eth2 ingress #11 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.786 | virtual-address | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, reply absent at source |
| 18.033 | switch1:eth2 ingress #12 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.215 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.218 s) |
| 18.298 | vrrp-primary log | interface,warning ether2: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; 01:00:0c:cc:cc:cc ETHERTYPE 0x0004 |
| 18.728 | step | Restore reception at the backup |
| 18.736 | fault | removed the rule for switch1:eth2, 20 packets dropped |
| 19.088 | recovery | full lab state after clearing the rule is fail |
| 19.432 | switch1:eth1 ingress #36 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 19.432 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.586 | recovery | full lab state after clearing the rule is pass |
| 19.715 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.719 s) |
| 19.740 | vrrp-backup VRRP | backup (read ended at 19.763 s) |
| 22.035 | switch1:eth2 ingress #23 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 22.050 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 22.216 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 22.219 s) |
| 22.435 | switch1:eth1 ingress #39 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 22.716 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 22.719 s) |
| 24.427 | switch1:eth1 ingress #41 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c7:ee:80 |
| 34.586 | step | Check for later changes |
| 48.491 | switch1:eth1 ingress #71 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c7:ee:80 |
| 64.587 | state | bridge host-entry sampling stopped |
| 64.587 | state | VRRP sampling stopped |
| 64.587 | steps | last step ended |
| 65.496 | state | check after the steps: pass |
| 65.496 | state | All three CHRs run the selected RouterOS build. pass |
| 65.496 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 65.496 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 65.496 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| 65.496 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| 65.496 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 65.496 | streams | measurement ended; captures wait for final replies |
| 66.027 | stopped | captures and streams stopped |
| 66.049 | switch1 log | script,info networka missed-advertisements end |
| 66.094 | vrrp-backup log | script,info networka missed-advertisements end |
| 66.131 | vrrp-primary log | script,info networka missed-advertisements end |
| 66.138 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
