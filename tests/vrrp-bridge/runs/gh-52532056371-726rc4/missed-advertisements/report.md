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
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 7 at one ping every 100 ms | 0.313003 to 0.520022 s | fail |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.313007 to 0.520019 s | fail |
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
- switch1 · 122 samples across 4 steps, longest interval 0.501665 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Interrupt reception at the backup | ether2 | ether2 | 4 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | Restore reception at the backup | ether2 | ether2 | 4 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | Check for later changes | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 1, CDP 2, ICMPv6 1, LLDP 2, MNDP 4, VRRP 61 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 2, CDP 4, ICMPv6 6, LLDP 2, MNDP 4, VRRP 3 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 16.729826 to 17.233989 | switch1:eth2 #2 (local, between reads), switch1:eth2 #3 (local, between reads), switch1:eth2 #4 (local, between reads), switch1:eth2 #5 (local, between reads), switch1:eth2 #6 (local, between reads), switch1:eth2 #7 (local, between reads), switch1:eth2 #8 (local, between reads), switch1:eth2 #9 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 17.229927 to 17.737532 | switch1:eth1 #25 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 17.730028 to 18.234512 | switch1:eth2 #10 (local, between reads), switch1:eth2 #11 (local, between reads), switch1:eth2 #12 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 18.230140 to 18.734246 | switch1:eth1 #27 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 18.730238 to 19.233919 | switch1:eth2 #13 (local, between reads), switch1:eth2 #14 (local, between reads), switch1:eth2 #15 (local, between reads), switch1:eth2 #16 (local, between reads), switch1:eth2 #17 (local, between reads), switch1:eth2 #18 (local, between reads), switch1:eth2 #19 (local, between reads), switch1:eth2 #20 (local, between reads), switch1:eth2 #21 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 19.230332 to 19.734783 | switch1:eth1 #28 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 21.730829 to 22.235060 | switch1:eth2 #22 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 22.230940 to 22.735848 | switch1:eth1 #31 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.372872 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.373818 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.374851 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.375867 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.376916 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.377945 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.379070 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.380062 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.381080 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.382153 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.383230 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.383338 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.384369 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.988292 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 16.988414 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 17.015498 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.179707 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 94630f2616a08419 |
| 17.179737 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 8017072d34a13cc3 |
| 17.179760 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 17.179766 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 17.179782 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:f1:35:00 | b13aa64dacdca9a7 |
| 17.389331 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.955486 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | 435fd86036ed09e8 |
| 17.956038 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 86 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::1 type=136 | 7e4b56c0700ef9fd |
| 17.990317 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.035452 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 18.391373 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.991396 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.995468 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 19.025419 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 19.095397 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 19.190578 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | d45fc7603dbae45a |
| 19.190610 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 18425176f321c304 |
| 19.190635 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 19.190642 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 19.190657 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:f1:35:00 | fc7aa319ba110c43 |
| 19.392436 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.393060 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.394138 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.995279 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 22.395184 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.396269 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 33.564328 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | a67edb4730849a30 |
| 33.564368 | switch1:eth1 | 44 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | de5787a45c7dd0e0 |
| 33.564376 | switch1:eth1 | 45 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.564392 | switch1:eth1 | 46 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:3e:a4:00 | 9481561c66e50df5 |
| 34.660844 | switch1:eth1 | 48 | 00:00:5e:00:01:14 | aa:c1:ab:9f:d6:fe | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:9f:d6:fe | e2541a3f59e68b1e |
| 63.569664 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | f9acd34680651781 |
| 63.569680 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 046ec4969867b99e |
| 63.569690 | switch1:eth1 | 80 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.569704 | switch1:eth1 | 81 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:3e:a4:00 | 9481561c66e50df5 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 130 samples, 0 unreachable, longest interval 0.500669 s.
- vrrp-backup · 130 samples, 0 unreachable, longest interval 0.500106 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.251 | test | missed-advertisements started in lab vrrp-bridge |
| -0.562 | state | lab state before the test, try 1: pass |
| -0.540 | switch1 log | script,info networka missed-advertisements start |
| -0.511 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.467 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.463 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.160 | state | check before the steps: pass |
| -0.160 | state | All three CHRs run the selected RouterOS build. pass |
| -0.160 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.160 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.160 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| -0.160 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| -0.160 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.159 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.159 | vrrp-backup VRRP | backup (read ended at -0.116 s) |
| -0.158 | vrrp-primary VRRP | master (read ended at -0.126 s) |
| -0.055 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.725 | quiet window | clean |
| 3.726 | state | watching bridge host entries on switch1 |
| 3.726 | step | Steady traffic |
| 3.726 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.730 s) |
| 13.726 | step | Interrupt reception at the backup |
| 13.778 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.788 | fault | read back the rule for switch1:eth2 |
| 16.986 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 16.988 | switch1:eth2 ingress #2 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 16.988 | switch1:eth2 ingress #3 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 17.015 | switch1:eth2 ingress #4 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.053 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source |
| 17.180 | switch1:eth2 ingress #5 | MNDP · src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 17.180 | switch1:eth2 ingress #6 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 17.180 | switch1:eth2 ingress #7 | CDP · device=vrrp-backup port=vrrp-lan |
| 17.180 | switch1:eth2 ingress #8 | CDP · device=vrrp-backup port=vrrp-lan |
| 17.180 | switch1:eth2 ingress #9 | LLDP · system=vrrp-backup chassis=52:54:00:f1:35:00 |
| 17.230 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 17.234 s) |
| 17.341 | vrrp-backup VRRP | master (read ended at 17.374 s) |
| 17.389 | switch1:eth1 ingress #25 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 17.730 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 17.738 s) |
| 17.955 | switch1:eth2 ingress #10 | ICMPv6 · src=:: dst=ff02::1:ff00:114 type=135 |
| 17.990 | switch1:eth2 ingress #11 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.035 | switch1:eth2 ingress #12 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 18.093 | virtual-address | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 18.193 | vrrp-primary log | interface,warning ether2: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; 01:00:0c:cc:cc:cc ETHERTYPE 0x0004 |
| 18.230 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.235 s) |
| 18.391 | switch1:eth1 ingress #27 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 18.730 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 18.734 s) |
| 18.788 | step | Restore reception at the backup |
| 18.797 | fault | removed the rule for switch1:eth2, 13 packets dropped |
| 18.991 | switch1:eth2 ingress #13 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.995 | switch1:eth2 ingress #14 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 19.025 | switch1:eth2 ingress #15 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 19.095 | switch1:eth2 ingress #16 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 19.122 | recovery | full lab state after clearing the rule is fail |
| 19.191 | switch1:eth2 ingress #17 | MNDP · src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 19.191 | switch1:eth2 ingress #18 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 19.191 | switch1:eth2 ingress #19 | CDP · device=vrrp-backup port=vrrp-lan |
| 19.191 | switch1:eth2 ingress #20 | CDP · device=vrrp-backup port=vrrp-lan |
| 19.191 | switch1:eth2 ingress #21 | LLDP · system=vrrp-backup chassis=52:54:00:f1:35:00 |
| 19.230 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 19.234 s) |
| 19.341 | vrrp-backup VRRP | backup (read ended at 19.403 s) |
| 19.392 | switch1:eth1 ingress #28 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 19.393 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.666 | recovery | full lab state after clearing the rule is pass |
| 19.730 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.735 s) |
| 21.995 | switch1:eth2 ingress #22 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 22.045 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source |
| 22.231 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 22.235 s) |
| 22.395 | switch1:eth1 ingress #31 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 22.731 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 22.736 s) |
| 34.661 | switch1:eth1 ingress #48 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:9f:d6:fe |
| 34.666 | step | Check for later changes |
| 64.667 | state | bridge host-entry sampling stopped |
| 64.667 | state | VRRP sampling stopped |
| 64.668 | steps | last step ended |
| 65.557 | state | check after the steps: pass |
| 65.557 | state | All three CHRs run the selected RouterOS build. pass |
| 65.557 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 65.557 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 65.557 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| 65.557 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| 65.557 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 65.557 | streams | measurement ended; captures wait for final replies |
| 66.079 | stopped | captures and streams stopped |
| 66.101 | switch1 log | script,info networka missed-advertisements end |
| 66.138 | vrrp-backup log | script,info networka missed-advertisements end |
| 66.181 | vrrp-primary log | script,info networka missed-advertisements end |
| 66.184 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
