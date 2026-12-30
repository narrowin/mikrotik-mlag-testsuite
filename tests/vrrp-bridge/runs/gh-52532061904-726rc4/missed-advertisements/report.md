# FAIL — missed-advertisements

Check whether a 5 s interruption toward the backup produces a late gratuitous ARP without MLAG or LACP.

- Step Interrupt reception at the backup is fail.
- Step Restore reception at the backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from ether2

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 8 at one ping every 100 ms | 0.416012 to 0.624011 s | fail |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.311999 to 0.520007 s | fail |
| Restore reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for later changes | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for later changes | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Bridge host entries

**fail**
- switch1 · 123 samples across 4 steps, longest interval 0.500126 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Interrupt reception at the backup | ether2 | ether3 | 1 | 0 | 1 |
| switch1 | 00:00:5e:00:01:14 | Restore reception at the backup | ether2 | ether2 | 3 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | Check for later changes | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 1, CDP 2, ICMPv6 1, LLDP 2, MNDP 4, VRRP 61 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 2, CDP 4, ICMPv6 7, LLDP 2, MNDP 4, VRRP 3 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 18.238931 to 18.742583 | switch1:eth2 #11 (local, between reads), switch1:eth2 #12 (local, between reads), switch1:eth2 #13 (local, between reads), switch1:eth2 #14 (local, between reads), switch1:eth2 #15 (local, between reads), switch1:eth2 #16 (local, between reads), switch1:eth2 #17 (local, between reads), switch1:eth2 #18 (local, between reads), switch1:eth2 #19 (local, between reads), switch1:eth2 #20 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 19.239097 to 19.742746 | switch1:eth1 #28 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 21.739532 to 22.243213 | switch1:eth2 #22 (local, overlaps read) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 22.239625 to 22.743169 | switch1:eth1 #31 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.630361 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.631451 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.631922 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.633029 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.634113 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.635232 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.636326 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.637429 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.638574 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.639263 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.640378 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.641462 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.641925 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.243578 | switch1:eth2 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 17.243681 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 17.265231 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.453205 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 4d21bf417deae2a6 |
| 17.453234 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 2d1aef2b830b42e8 |
| 17.453257 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 17.453267 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 17.453285 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:46:81:00 | 3a4028e928603423 |
| 17.455210 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.475206 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | 63ef28ecd40931f9 |
| 17.475553 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 86 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::1 type=136 | 7e4b56c0700ef9fd |
| 17.644639 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.243827 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.505264 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.535213 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.644650 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.665220 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.705861 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 8eaefa0a82f6a9db |
| 18.705891 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 778069bc68837f37 |
| 18.705921 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 18.705938 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 18.705956 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:46:81:00 | 1289521e38b07493 |
| 18.715207 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 19.236359 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 19.647194 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.648267 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.649278 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.240358 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 22.650397 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.651468 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 31.391466 | switch1:eth1 | 40 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 314b6f4369726f28 |
| 31.391487 | switch1:eth1 | 41 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7650aac2d5ab4e0f |
| 31.391536 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 31.391549 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:6b:f9:00 | cd5bf7ceef302150 |
| 47.153869 | switch1:eth1 | 60 | 00:00:5e:00:01:14 | aa:c1:ab:40:3b:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:40:3b:14 | e961f05ba2e6a9f8 |
| 61.392643 | switch1:eth1 | 75 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 25c6b1448e5c1f7a |
| 61.392668 | switch1:eth1 | 76 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4a586828096bec0c |
| 61.392700 | switch1:eth1 | 77 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 61.392717 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:6b:f9:00 | cd5bf7ceef302150 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 131 samples, 0 unreachable, longest interval 0.500337 s.
- vrrp-backup · 131 samples, 0 unreachable, longest interval 0.500127 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.233 | test | missed-advertisements started in lab vrrp-bridge |
| -0.561 | state | lab state before the test, try 1: pass |
| -0.524 | switch1 log | script,info networka missed-advertisements start |
| -0.497 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.467 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.463 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.161 | state | check before the steps: pass |
| -0.161 | state | All three CHRs run the selected RouterOS build. pass |
| -0.161 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.161 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.161 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| -0.161 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| -0.161 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.161 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.160 | vrrp-primary VRRP | master (read ended at -0.117 s) |
| -0.160 | vrrp-backup VRRP | backup (read ended at -0.133 s) |
| -0.056 | capture | started at host3:eth1 |
| -0.005 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.736 | quiet window | clean |
| 3.736 | state | watching bridge host entries on switch1 |
| 3.736 | step | Steady traffic |
| 3.736 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.740 s) |
| 13.737 | step | Interrupt reception at the backup |
| 13.771 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.781 | fault | read back the rule for switch1:eth2 |
| 17.244 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 17.244 | switch1:eth2 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 17.266 | virtual-address | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 17.340 | vrrp-backup VRRP | master (read ended at 17.373 s) |
| 18.244 | switch1:eth2 ingress #11 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.306 | virtual-address | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, reply absent at source |
| 18.505 | switch1:eth2 ingress #12 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.532 | vrrp-primary log | interface,warning ether2: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; 01:00:0c:cc:cc:cc ETHERTYPE 0x0004 |
| 18.535 | switch1:eth2 ingress #13 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.665 | switch1:eth2 ingress #14 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.706 | switch1:eth2 ingress #15 | MNDP · src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 18.706 | switch1:eth2 ingress #16 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 18.706 | switch1:eth2 ingress #17 | CDP · device=vrrp-backup port=vrrp-lan |
| 18.706 | switch1:eth2 ingress #18 | CDP · device=vrrp-backup port=vrrp-lan |
| 18.706 | switch1:eth2 ingress #19 | LLDP · system=vrrp-backup chassis=52:54:00:46:81:00 |
| 18.715 | switch1:eth2 ingress #20 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.739 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.743 s) |
| 18.781 | step | Restore reception at the backup |
| 18.792 | fault | removed the rule for switch1:eth2, 15 packets dropped |
| 19.135 | recovery | full lab state after clearing the rule is fail |
| 19.647 | switch1:eth1 ingress #28 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 19.648 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.679 | recovery | full lab state after clearing the rule is fail |
| 19.739 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.743 s) |
| 19.840 | vrrp-backup VRRP | backup (read ended at 19.865 s) |
| 20.169 | recovery | full lab state after clearing the rule is pass |
| 22.240 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 22.243 s) |
| 22.240 | switch1:eth2 ingress #22 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 22.258 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 22.650 | switch1:eth1 ingress #31 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 22.740 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 22.743 s) |
| 35.170 | step | Check for later changes |
| 47.154 | switch1:eth1 ingress #60 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:40:3b:14 |
| 65.170 | state | bridge host-entry sampling stopped |
| 65.170 | state | VRRP sampling stopped |
| 65.171 | steps | last step ended |
| 66.067 | state | check after the steps: pass |
| 66.067 | state | All three CHRs run the selected RouterOS build. pass |
| 66.067 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 66.067 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 66.067 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| 66.067 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| 66.067 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 66.067 | streams | measurement ended; captures wait for final replies |
| 66.597 | stopped | captures and streams stopped |
| 66.631 | switch1 log | script,info networka missed-advertisements end |
| 66.665 | vrrp-backup log | script,info networka missed-advertisements end |
| 66.710 | vrrp-primary log | script,info networka missed-advertisements end |
| 66.711 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
