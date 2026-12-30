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
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 8 at one ping every 100 ms | 0.311996 to 0.520068 s | fail |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 3 at one ping every 100 ms | 0.20801 to 0.416017 s | fail |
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
- switch1 · 122 samples across 4 steps, longest interval 0.500229 s.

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
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 2, CDP 4, ICMPv6 7, LLDP 2, MNDP 4, VRRP 3 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 16.701083 to 17.203516 | switch1:eth2 #1 (local, between reads), switch1:eth2 #2 (local, between reads), switch1:eth2 #3 (local, between reads), switch1:eth2 #4 (local, between reads), switch1:eth2 #5 (local, between reads), switch1:eth2 #6 (local, between reads), switch1:eth2 #7 (local, between reads), switch1:eth2 #8 (local, between reads), switch1:eth2 #9 (local, between reads), switch1:eth2 #10 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 17.201147 to 17.703755 | switch1:eth1 #25 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 17.701229 to 18.203831 | switch1:eth2 #11 (local, between reads), switch1:eth2 #12 (local, between reads), switch1:eth2 #13 (local, between reads), switch1:eth2 #14 (local, between reads), switch1:eth2 #15 (local, between reads), switch1:eth2 #16 (local, between reads), switch1:eth2 #17 (local, between reads), switch1:eth2 #18 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 18.201308 to 18.703776 | switch1:eth1 #26 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 18.701397 to 19.203823 | switch1:eth2 #19 (local, between reads), switch1:eth2 #20 (local, between reads), switch1:eth2 #21 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 19.201504 to 19.703928 | switch1:eth1 #27 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 21.701947 to 22.204531 | switch1:eth2 #22 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 22.202037 to 22.704604 | switch1:eth1 #30 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.231448 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.232559 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.233671 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.234152 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.235236 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.236333 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.237491 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.238507 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.239622 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.240561 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.241654 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.242767 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.243890 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.845570 | switch1:eth2 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 16.845630 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 16.872852 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 16.902976 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | c505a4e6ce665a94 |
| 16.903272 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 86 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::1 type=136 | 7e4b56c0700ef9fd |
| 17.048791 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 34797cd3670a79a9 |
| 17.048803 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 43402559e1449f63 |
| 17.048818 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 17.048822 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 17.048836 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:7b:4c:00 | eaf0e31be57c4669 |
| 17.152831 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.246370 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.849543 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 17.912993 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 17.942836 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.113508 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | a1553bcd7166ea97 |
| 18.113523 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 58144fac1c789a6b |
| 18.113535 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 18.113539 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 18.113554 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:7b:4c:00 | 3c506d1afb72ba00 |
| 18.250403 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.712799 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.853649 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.872777 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 19.254213 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.255277 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.256366 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.847338 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 22.257631 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.258611 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 32.265575 | switch1:eth1 | 40 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1f45017040c022e1 |
| 32.265586 | switch1:eth1 | 41 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4666835ce45dbaea |
| 32.265591 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 32.265606 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:d0:15:00 | 2b85d9b697d91ae9 |
| 35.986373 | switch1:eth1 | 48 | 00:00:5e:00:01:14 | aa:c1:ab:1f:0a:83 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:1f:0a:83 | 7ec7628b460f98cb |
| 62.261523 | switch1:eth1 | 75 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 38b1b16636226186 |
| 62.261540 | switch1:eth1 | 76 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | dee9fbde25b7cdb3 |
| 62.261553 | switch1:eth1 | 77 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 62.261566 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:d0:15:00 | 2b85d9b697d91ae9 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 130 samples, 0 unreachable, longest interval 0.500141 s.
- vrrp-backup · 130 samples, 0 unreachable, longest interval 0.500193 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.200 | test | missed-advertisements started in lab vrrp-bridge |
| -0.562 | state | lab state before the test, try 1: pass |
| -0.539 | switch1 log | script,info networka missed-advertisements start |
| -0.497 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.469 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.467 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.160 | state | check before the steps: pass |
| -0.160 | state | All three CHRs run the selected RouterOS build. pass |
| -0.160 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.160 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.160 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| -0.160 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| -0.160 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.160 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.159 | vrrp-primary VRRP | master (read ended at -0.127 s) |
| -0.159 | vrrp-backup VRRP | backup (read ended at -0.116 s) |
| -0.055 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.698 | quiet window | clean |
| 3.698 | state | watching bridge host entries on switch1 |
| 3.698 | step | Steady traffic |
| 3.699 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.701 s) |
| 13.699 | step | Interrupt reception at the backup |
| 13.736 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.743 | fault | read back the rule for switch1:eth2 |
| 16.841 | vrrp-backup VRRP | master (read ended at 16.874 s) |
| 16.844 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 16.846 | switch1:eth2 ingress #1 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 16.846 | switch1:eth2 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 16.850 | virtual-address | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.873 | switch1:eth2 ingress #3 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 16.903 | switch1:eth2 ingress #4 | ICMPv6 · src=:: dst=ff02::1:ff00:114 type=135 |
| 17.049 | switch1:eth2 ingress #5 | MNDP · src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 17.049 | switch1:eth2 ingress #6 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 17.049 | switch1:eth2 ingress #7 | CDP · device=vrrp-backup port=vrrp-lan |
| 17.049 | switch1:eth2 ingress #8 | CDP · device=vrrp-backup port=vrrp-lan |
| 17.049 | switch1:eth2 ingress #9 | LLDP · system=vrrp-backup chassis=52:54:00:7b:4c:00 |
| 17.058 | virtual-address | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 17.153 | switch1:eth2 ingress #10 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.201 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 17.204 s) |
| 17.246 | switch1:eth1 ingress #25 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 17.701 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 17.704 s) |
| 17.850 | switch1:eth2 ingress #11 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 17.890 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 17.913 | switch1:eth2 ingress #12 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 17.943 | switch1:eth2 ingress #13 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.094 | vrrp-primary log | interface,warning ether2: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; ff:ff:ff:ff:ff:ff ETHERTYPE 0x0800 IP UDP 10.0.20.254:5678 -&gt; 255.255.255.255:5678 |
| 18.114 | switch1:eth2 ingress #14 | MNDP · src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 18.114 | switch1:eth2 ingress #15 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 18.114 | switch1:eth2 ingress #16 | CDP · device=vrrp-backup port=vrrp-lan |
| 18.114 | switch1:eth2 ingress #17 | CDP · device=vrrp-backup port=vrrp-lan |
| 18.114 | switch1:eth2 ingress #18 | LLDP · system=vrrp-backup chassis=52:54:00:7b:4c:00 |
| 18.201 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.204 s) |
| 18.250 | switch1:eth1 ingress #26 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 18.701 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 18.704 s) |
| 18.713 | switch1:eth2 ingress #19 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.722 | virtual-address | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 18.743 | step | Restore reception at the backup |
| 18.750 | fault | removed the rule for switch1:eth2, 14 packets dropped |
| 18.854 | switch1:eth2 ingress #20 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.873 | switch1:eth2 ingress #21 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 19.081 | recovery | full lab state after clearing the rule is fail |
| 19.202 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 19.204 s) |
| 19.254 | switch1:eth1 ingress #27 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 19.255 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.341 | vrrp-backup VRRP | backup (read ended at 19.413 s) |
| 19.621 | recovery | full lab state after clearing the rule is pass |
| 19.702 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.704 s) |
| 21.847 | switch1:eth2 ingress #22 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 21.946 | virtual-address | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 22.202 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 22.205 s) |
| 22.258 | switch1:eth1 ingress #30 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 22.702 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 22.705 s) |
| 34.621 | step | Check for later changes |
| 35.986 | switch1:eth1 ingress #48 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:1f:0a:83 |
| 64.621 | state | bridge host-entry sampling stopped |
| 64.622 | state | VRRP sampling stopped |
| 64.622 | steps | last step ended |
| 65.521 | state | check after the steps: pass |
| 65.521 | state | All three CHRs run the selected RouterOS build. pass |
| 65.521 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 65.521 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 65.521 | state | Each router bridges only ether2 with spanning tree and MLAG off. pass |
| 65.521 | state | The VRRP primary owns the virtual address and the backup is ready, both on lan. pass |
| 65.521 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 65.521 | streams | measurement ended; captures wait for final replies |
| 66.050 | stopped | captures and streams stopped |
| 66.070 | switch1 log | script,info networka missed-advertisements end |
| 66.100 | vrrp-backup log | script,info networka missed-advertisements end |
| 66.138 | vrrp-primary log | script,info networka missed-advertisements end |
| 66.143 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
