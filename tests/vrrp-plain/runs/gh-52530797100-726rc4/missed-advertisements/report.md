# FAIL — missed-advertisements

Check whether a 5 s interruption toward the backup produces a late gratuitous ARP without MLAG or LACP.

- Step Interrupt reception at the backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from ether2

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 9 at one ping every 100 ms | 0.312032 to 0.520993 s | fail |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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
- switch1 · 121 samples across 4 steps, longest interval 0.500142 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Interrupt reception at the backup | ether2 | ether3 | 5 | 0 | 3 |
| switch1 | 00:00:5e:00:01:14 | Restore reception at the backup | ether2 | ether2 | 1 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Check for later changes | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 4, CDP 2, LLDP 2, MNDP 4, VRRP 61 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 2, CDP 4, ICMPv6 6, LLDP 2, MNDP 4, VRRP 3 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 16.222755 to 16.727237 | switch1:eth2 #1 (local, between reads), switch1:eth2 #2 (local, between reads), switch1:eth2 #3 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 16.722865 to 17.226621 | switch1:eth1 #24 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 17.222984 to 17.726739 | switch1:eth2 #9 (local, between reads), switch1:eth2 #10 (local, between reads), switch1:eth2 #11 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 17.723092 to 18.227093 | switch1:eth1 #25 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 18.223207 to 18.726964 | switch1:eth2 #12 (local, between reads), switch1:eth2 #13 (local, between reads), switch1:eth2 #14 (local, between reads), switch1:eth2 #15 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 18.723330 to 19.227274 | switch1:eth1 #26 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 3.923481 | switch1:eth1 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.923984 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.925125 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.926265 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.927379 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.928633 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.929393 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.930600 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.931735 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.932935 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.934008 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.935127 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.936243 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.537418 | switch1:eth2 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 16.537466 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 16.537891 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 00:00:5e:00:01:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 | f9207d2b009f496a |
| 16.565052 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 16.739907 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | b8357b12f0f811a9 |
| 16.739941 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 4d65b17818c7d15e |
| 16.739963 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 16.739969 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 16.739989 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:22:db:00 | ba97355cd00f2d19 |
| 16.938528 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.495082 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | 05b1c0cdf0a8ed11 |
| 17.540619 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 17.575030 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.941643 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.535100 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.541708 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.565041 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.705059 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.737122 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 378d5146ad6d589f |
| 18.737158 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | b3dd5dc8a993c092 |
| 18.737179 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 18.737187 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 18.737204 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:22:db:00 | 89e87d59a05e56bd |
| 18.942499 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.943652 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.944057 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.464157 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | aa:c1:ab:a9:ae:06 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:a9:ae:06 | 6bf132777b8af788 |
| 21.535118 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 21.535508 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 00:00:5e:00:01:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 | f9207d2b009f496a |
| 21.945123 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.946315 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 32.392245 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | e2bfaf4a914d6cf3 |
| 32.392262 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 230c26e1561d53bf |
| 32.392279 | switch1:eth1 | 44 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 32.392287 | switch1:eth1 | 45 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:88:5b:00 | 24af03e02ea79d19 |
| 42.968108 | switch1:eth1 | 56 | 00:00:5e:00:01:14 | aa:c1:ab:a9:ae:06 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:a9:ae:06 | 6bf132777b8af788 |
| 62.385325 | switch1:eth1 | 77 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ff07e0a34194e998 |
| 62.385340 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 83dd083af0d0cf98 |
| 62.385354 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 62.385360 | switch1:eth1 | 80 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:88:5b:00 | 24af03e02ea79d19 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 129 samples, 0 unreachable, longest interval 0.500134 s.
- vrrp-backup · 129 samples, 0 unreachable, longest interval 0.500119 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.201 | test | missed-advertisements started in lab vrrp-plain |
| -0.589 | state | lab state before the test, try 1: pass |
| -0.551 | switch1 log | script,info networka missed-advertisements start |
| -0.503 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.467 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.459 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.209 | state | check before the steps: pass |
| -0.209 | state | All three CHRs run the selected RouterOS build. pass |
| -0.209 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.209 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.209 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.209 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.209 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.209 | vrrp-primary VRRP | master (read ended at -0.166 s) |
| -0.208 | vrrp-backup VRRP | backup (read ended at -0.165 s) |
| -0.055 | capture | started at host3:eth1 |
| -0.003 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.719 | quiet window | clean |
| 3.719 | state | watching bridge host entries on switch1 |
| 3.720 | step | Steady traffic |
| 3.720 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.724 s) |
| 13.720 | step | Interrupt reception at the backup |
| 13.760 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.769 | fault | read back the rule for switch1:eth2 |
| 16.535 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 16.537 | switch1:eth2 ingress #1 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 16.537 | switch1:eth2 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 16.538 | switch1:eth1 ingress #23 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 |
| 16.565 | switch1:eth2 ingress #3 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 16.641 | virtual-address | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.417 s, reply absent at source |
| 16.723 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 16.727 s) |
| 16.792 | vrrp-backup VRRP | master (read ended at 16.835 s) |
| 16.939 | switch1:eth1 ingress #24 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 17.223 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 17.227 s) |
| 17.495 | switch1:eth2 ingress #9 | ICMPv6 · src=:: dst=ff02::1:ff00:114 type=135 |
| 17.541 | switch1:eth2 ingress #10 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 17.575 | switch1:eth2 ingress #11 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.576 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, reply absent at source |
| 17.723 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 17.727 s) |
| 17.942 | switch1:eth1 ingress #25 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 18.223 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 18.227 s) |
| 18.535 | switch1:eth2 ingress #12 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.542 | switch1:eth2 ingress #13 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.565 | switch1:eth2 ingress #14 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.616 | virtual-address | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 18.705 | switch1:eth2 ingress #15 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.723 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.727 s) |
| 18.769 | step | Restore reception at the backup |
| 18.778 | fault | removed the rule for switch1:eth2, 15 packets dropped |
| 18.942 | switch1:eth1 ingress #26 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 18.943 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.017 | recovery | full lab state after clearing the rule is pass |
| 19.223 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.227 s) |
| 19.292 | vrrp-backup VRRP | backup (read ended at 19.325 s) |
| 21.464 | switch1:eth1 ingress #29 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:a9:ae:06 |
| 21.535 | switch1:eth2 ingress #21 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 21.536 | switch1:eth1 ingress #30 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 |
| 34.017 | step | Check for later changes |
| 42.968 | switch1:eth1 ingress #56 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:a9:ae:06 |
| 64.018 | state | bridge host-entry sampling stopped |
| 64.018 | state | VRRP sampling stopped |
| 64.018 | steps | last step ended |
| 64.888 | state | check after the steps: pass |
| 64.888 | state | All three CHRs run the selected RouterOS build. pass |
| 64.888 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 64.888 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 64.888 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 64.888 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 64.889 | streams | measurement ended; captures wait for final replies |
| 65.414 | stopped | captures and streams stopped |
| 65.452 | switch1 log | script,info networka missed-advertisements end |
| 65.486 | vrrp-backup log | script,info networka missed-advertisements end |
| 65.520 | vrrp-primary log | script,info networka missed-advertisements end |
| 65.524 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
