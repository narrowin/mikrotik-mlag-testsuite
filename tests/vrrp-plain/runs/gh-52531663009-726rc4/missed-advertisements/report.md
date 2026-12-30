# FAIL — missed-advertisements

Check whether a 5 s interruption toward the backup produces a late gratuitous ARP without MLAG or LACP.

- Step Interrupt reception at the backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from ether2

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 11 at one ping every 100 ms | 0.624026 to 0.832031 s | fail |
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
- switch1 · 122 samples across 4 steps, longest interval 0.500116 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Interrupt reception at the backup | ether2 | ether2 | 4 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | Restore reception at the backup | ether2 | ether2 | 2 | 0 | 1 |
| switch1 | 00:00:5e:00:01:14 | Check for later changes | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 4, CDP 2, LLDP 2, MNDP 4, VRRP 61 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 2, CDP 4, ICMPv6 7, LLDP 2, MNDP 4, VRRP 3 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 16.742564 to 17.246125 | switch1:eth2 #1 (local, between reads), switch1:eth2 #2 (local, between reads), switch1:eth2 #3 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 17.242661 to 17.746223 | switch1:eth1 #26 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 17.742753 to 18.246198 | switch1:eth2 #9 (local, between reads), switch1:eth2 #10 (local, between reads), switch1:eth2 #11 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 18.242857 to 18.746385 | switch1:eth1 #27 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 18.742953 to 19.246776 | switch1:eth2 #12 (local, between reads), switch1:eth2 #13 (local, between reads), switch1:eth2 #14 (local, between reads), switch1:eth2 #15 (local, between reads), switch1:eth2 #16 (local, between reads), switch1:eth2 #17 (local, between reads), switch1:eth2 #18 (local, between reads), switch1:eth2 #19 (local, between reads), switch1:eth2 #20 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 19.243051 to 19.759211 | switch1:eth1 #28 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.569431 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.570518 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.571627 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.571985 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.573079 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.573322 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.574455 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.575537 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.575727 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.576812 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.577888 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.578957 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.580026 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.178915 | switch1:eth2 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 17.178960 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 17.179434 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 00:00:5e:00:01:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 | f9207d2b009f496a |
| 17.202015 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.381280 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 91630ea8a8fb7132 |
| 17.381319 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | d8bc1ff609c13af4 |
| 17.381345 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 17.381357 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 17.381375 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:95:74:00 | b360ceb853464dbb |
| 17.580057 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.792005 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.882018 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | d6fd0e852b54a0d6 |
| 18.182009 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.582915 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.921999 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.951934 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 19.123936 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | c6a85e1bc8b4559e |
| 19.123976 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | deac5bab4bdad302 |
| 19.124004 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 19.124012 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 19.124033 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:95:74:00 | 7e86adb9cbd16779 |
| 19.131960 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 19.183777 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 19.581973 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 19.584651 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.585561 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.586669 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.187743 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 22.188091 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 00:00:5e:00:01:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 | f9207d2b009f496a |
| 22.587716 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.588808 | switch1:eth1 | 33 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 30.235785 | switch1:eth1 | 40 | 00:00:5e:00:01:14 | aa:c1:ab:46:a6:d4 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:46:a6:d4 | 540fad33f164bc0b |
| 33.004372 | switch1:eth1 | 44 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 339e0601a56d87ac |
| 33.004392 | switch1:eth1 | 45 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 87a25df94da1e6f7 |
| 33.004411 | switch1:eth1 | 46 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.004418 | switch1:eth1 | 47 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:f9:70:00 | f9637899525e3570 |
| 60.444643 | switch1:eth1 | 75 | 00:00:5e:00:01:14 | aa:c1:ab:46:a6:d4 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:46:a6:d4 | 540fad33f164bc0b |
| 62.996619 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5553a9af945a095c |
| 62.996637 | switch1:eth1 | 80 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | d236afedab9dd727 |
| 62.996659 | switch1:eth1 | 81 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 62.996669 | switch1:eth1 | 82 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:f9:70:00 | f9637899525e3570 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 131 samples, 0 unreachable, longest interval 0.500114 s.
- vrrp-backup · 131 samples, 0 unreachable, longest interval 0.500137 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.208 | test | missed-advertisements started in lab vrrp-plain |
| -0.567 | state | lab state before the test, try 1: pass |
| -0.532 | switch1 log | script,info networka missed-advertisements start |
| -0.500 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.468 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.466 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.210 | state | check before the steps: pass |
| -0.210 | state | All three CHRs run the selected RouterOS build. pass |
| -0.210 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.210 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.210 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.210 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.210 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.209 | vrrp-primary VRRP | master (read ended at -0.182 s) |
| -0.209 | vrrp-backup VRRP | backup (read ended at -0.176 s) |
| -0.105 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.739 | quiet window | clean |
| 3.740 | state | watching bridge host entries on switch1 |
| 3.740 | step | Steady traffic |
| 4.240 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 4.243 s) |
| 13.741 | step | Interrupt reception at the backup |
| 13.785 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.796 | fault | read back the rule for switch1:eth2 |
| 17.179 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 17.179 | switch1:eth2 ingress #1 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 17.179 | switch1:eth2 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 17.179 | switch1:eth1 ingress #25 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 |
| 17.202 | switch1:eth2 ingress #3 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.243 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 17.246 s) |
| 17.260 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source |
| 17.291 | vrrp-backup VRRP | master (read ended at 17.324 s) |
| 17.580 | switch1:eth1 ingress #26 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 17.743 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 17.746 s) |
| 17.792 | switch1:eth2 ingress #9 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.882 | switch1:eth2 ingress #10 | ICMPv6 · src=:: dst=ff02::1:ff00:114 type=135 |
| 17.883 | virtual-address | 7 pings lost at one ping every 100 ms, traffic stopped for 0.624 to 0.832 s, reply absent at source |
| 18.182 | switch1:eth2 ingress #11 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.243 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.246 s) |
| 18.583 | switch1:eth1 ingress #27 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 18.743 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 18.746 s) |
| 18.796 | step | Restore reception at the backup |
| 18.806 | fault | removed the rule for switch1:eth2, 18 packets dropped |
| 18.922 | switch1:eth2 ingress #12 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.952 | switch1:eth2 ingress #13 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 19.063 | recovery | full lab state after clearing the rule is fail |
| 19.124 | switch1:eth2 ingress #14 | MNDP · src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 19.124 | switch1:eth2 ingress #15 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 19.124 | switch1:eth2 ingress #16 | CDP · device=vrrp-backup port=vrrp-lan |
| 19.124 | switch1:eth2 ingress #17 | CDP · device=vrrp-backup port=vrrp-lan |
| 19.124 | switch1:eth2 ingress #18 | LLDP · system=vrrp-backup chassis=52:54:00:95:74:00 |
| 19.132 | switch1:eth2 ingress #19 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 19.184 | switch1:eth2 ingress #20 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 19.243 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 19.247 s) |
| 19.521 | recovery | full lab state after clearing the rule is fail |
| 19.585 | switch1:eth1 ingress #28 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 19.585 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.743 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.759 s) |
| 19.791 | vrrp-backup VRRP | backup (read ended at 19.842 s) |
| 19.971 | recovery | full lab state after clearing the rule is pass |
| 22.188 | switch1:eth2 ingress #22 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 22.188 | switch1:eth1 ingress #31 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 |
| 30.236 | switch1:eth1 ingress #40 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:46:a6:d4 |
| 34.971 | step | Check for later changes |
| 60.445 | switch1:eth1 ingress #75 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:46:a6:d4 |
| 64.971 | state | bridge host-entry sampling stopped |
| 64.972 | state | VRRP sampling stopped |
| 64.972 | steps | last step ended |
| 65.813 | state | check after the steps: pass |
| 65.813 | state | All three CHRs run the selected RouterOS build. pass |
| 65.813 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 65.813 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 65.813 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 65.813 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 65.813 | streams | measurement ended; captures wait for final replies |
| 66.342 | stopped | captures and streams stopped |
| 66.377 | switch1 log | script,info networka missed-advertisements end |
| 66.411 | vrrp-backup log | script,info networka missed-advertisements end |
| 66.453 | vrrp-primary log | script,info networka missed-advertisements end |
| 66.456 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
