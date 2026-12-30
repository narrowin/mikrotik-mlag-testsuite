# FAIL — missed-advertisements

Check whether a 5 s interruption toward the backup produces a late gratuitous ARP without MLAG or LACP.

- Step Interrupt reception at the backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from ether2

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Interrupt reception at the backup | host3:eth1 → 10.0.20.254 | 0 s | 8 at one ping every 100 ms | 0.312018 to 0.520025 s | fail |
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
- switch1 · 122 samples across 4 steps, longest interval 0.500345 s.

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
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 16.736438 to 17.240382 | switch1:eth2 #1 (local, between reads), switch1:eth2 #2 (local, between reads), switch1:eth2 #3 (local, between reads), switch1:eth2 #4 (local, between reads), switch1:eth2 #5 (local, between reads), switch1:eth2 #6 (local, between reads), switch1:eth2 #7 (local, between reads), switch1:eth2 #8 (local, between reads), switch1:eth2 #9 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 17.236538 to 17.740643 | switch1:eth1 #25 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 17.736622 to 18.240380 | switch1:eth2 #11 (local, between reads), switch1:eth2 #12 (local, between reads), switch1:eth2 #13 (local, between reads), switch1:eth2 #14 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 18.236711 to 18.741362 | switch1:eth1 #26 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether2 | ether3 | 18.736806 to 19.241439 | switch1:eth2 #21 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | ether3 | ether2 | 19.236907 to 19.741558 | switch1:eth1 #27 (local, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.408218 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.408644 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.409769 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.410841 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.411939 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.413033 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.414131 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.415216 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.416011 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.417080 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.418178 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.418697 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.419787 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.021648 | switch1:eth2 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 17.021706 | switch1:eth2 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 17.022439 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 00:00:5e:00:01:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 | f9207d2b009f496a |
| 17.042627 | switch1:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.092604 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:ff:00:01:14 | 86 | ICMPv6 | src=:: dst=ff02::1:ff00:114 type=135 | ac4ecc34d5da41c2 |
| 17.226198 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | d2baeb6d24377aea |
| 17.226235 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 35bc6279ed0e385e |
| 17.226262 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 17.226276 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 17.226297 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:b4:a4:00 | e4347913c5565715 |
| 17.242590 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 17.422663 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.027120 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 18.132632 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.162603 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.212593 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 130 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | 8294fa0add728526 |
| 18.328710 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 219 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 4377e9a04186ebe9 |
| 18.328742 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 199 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 7220a0b4ca24186c |
| 18.328765 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 189 | CDP | device=vrrp-backup port=vrrp-lan | 7e45b434ffe9e9c5 |
| 18.328779 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 18.328797 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 169 | LLDP | system=vrrp-backup chassis=52:54:00:b4:a4:00 | 369bc86729a0b95c |
| 18.342604 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 90 | ICMPv6 | src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 | bbd66e20d44be434 |
| 18.417988 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.019047 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 19.420012 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.421119 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.422173 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.023323 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 22.023795 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 00:00:5e:00:01:14 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 | f9207d2b009f496a |
| 22.423295 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.424413 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.476754 | switch1:eth1 | 33 | 00:00:5e:00:01:14 | aa:c1:ab:80:41:54 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:80:41:54 | 902fa92b7e59edd4 |
| 30.659824 | switch1:eth1 | 41 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5c471e9c190cb7b7 |
| 30.659847 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | b8b3c7bc6746016a |
| 30.659886 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 30.659904 | switch1:eth1 | 44 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:86:3b:00 | 185a8da654255b81 |
| 47.028763 | switch1:eth1 | 61 | 00:00:5e:00:01:14 | aa:c1:ab:80:41:54 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:80:41:54 | 902fa92b7e59edd4 |
| 60.657327 | switch1:eth1 | 76 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | af5f9a0e10363125 |
| 60.657346 | switch1:eth1 | 77 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 66240a939f20e790 |
| 60.657374 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 60.657414 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:86:3b:00 | 185a8da654255b81 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 130 samples, 0 unreachable, longest interval 0.500247 s.
- vrrp-backup · 130 samples, 0 unreachable, longest interval 0.500172 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.273 | test | missed-advertisements started in lab vrrp-plain |
| -0.640 | state | lab state before the test, try 1: pass |
| -0.603 | switch1 log | script,info networka missed-advertisements start |
| -0.567 | vrrp-backup log | script,info networka missed-advertisements start |
| -0.525 | vrrp-primary log | script,info networka missed-advertisements start |
| -0.521 | switch log | marker 'networka missed-advertisements start' written on switch1, vrrp-backup, vrrp-primary |
| -0.261 | state | check before the steps: pass |
| -0.261 | state | All three CHRs run the selected RouterOS build. pass |
| -0.261 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.261 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.261 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.261 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.261 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.260 | vrrp-primary VRRP | master (read ended at -0.227 s) |
| -0.260 | vrrp-backup VRRP | backup (read ended at -0.233 s) |
| -0.106 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.734 | quiet window | clean |
| 3.734 | state | watching bridge host entries on switch1 |
| 3.734 | step | Steady traffic |
| 3.734 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.738 s) |
| 13.734 | step | Interrupt reception at the backup |
| 13.776 | fault | applying the rule for switch1:eth2 on switch1:eth2 |
| 13.787 | fault | read back the rule for switch1:eth2 |
| 17.022 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 17.022 | switch1:eth2 ingress #1 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 17.022 | switch1:eth2 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 17.022 | switch1:eth1 ingress #24 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 |
| 17.043 | switch1:eth2 ingress #3 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 17.052 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 17.093 | switch1:eth2 ingress #4 | ICMPv6 · src=:: dst=ff02::1:ff00:114 type=135 |
| 17.226 | switch1:eth2 ingress #5 | MNDP · src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 17.226 | switch1:eth2 ingress #6 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 17.226 | switch1:eth2 ingress #7 | CDP · device=vrrp-backup port=vrrp-lan |
| 17.226 | switch1:eth2 ingress #8 | CDP · device=vrrp-backup port=vrrp-lan |
| 17.226 | switch1:eth2 ingress #9 | LLDP · system=vrrp-backup chassis=52:54:00:b4:a4:00 |
| 17.237 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 17.240 s) |
| 17.240 | vrrp-backup VRRP | master (read ended at 17.283 s) |
| 17.423 | switch1:eth1 ingress #25 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 17.737 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 17.741 s) |
| 18.027 | switch1:eth2 ingress #11 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 18.092 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 18.133 | switch1:eth2 ingress #12 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.163 | switch1:eth2 ingress #13 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.213 | switch1:eth2 ingress #14 | ICMPv6 · src=fe80::200:5eff:fe00:114 dst=ff02::16 type=143 |
| 18.237 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 18.240 s) |
| 18.418 | switch1:eth1 ingress #26 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 18.737 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 18.741 s) |
| 18.787 | step | Restore reception at the backup |
| 18.799 | fault | removed the rule for switch1:eth2, 14 packets dropped |
| 19.019 | switch1:eth2 ingress #21 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 19.054 | recovery | full lab state after clearing the rule is fail |
| 19.237 | switch1 00:00:5e:00:01:14 | ether3 (read ended at 19.241 s) |
| 19.420 | switch1:eth1 ingress #27 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 19.421 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 19.506 | recovery | full lab state after clearing the rule is pass |
| 19.737 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 19.742 s) |
| 19.740 | vrrp-backup VRRP | backup (read ended at 19.783 s) |
| 22.023 | switch1:eth2 ingress #22 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 22.024 | switch1:eth1 ingress #30 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:5e:00:01:14 |
| 23.477 | switch1:eth1 ingress #33 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:80:41:54 |
| 34.506 | step | Check for later changes |
| 47.029 | switch1:eth1 ingress #61 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:80:41:54 |
| 64.506 | state | bridge host-entry sampling stopped |
| 64.507 | state | VRRP sampling stopped |
| 64.507 | steps | last step ended |
| 65.353 | state | check after the steps: pass |
| 65.353 | state | All three CHRs run the selected RouterOS build. pass |
| 65.353 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 65.353 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 65.353 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 65.353 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 65.353 | streams | measurement ended; captures wait for final replies |
| 65.878 | stopped | captures and streams stopped |
| 65.904 | switch1 log | script,info networka missed-advertisements end |
| 65.931 | vrrp-backup log | script,info networka missed-advertisements end |
| 65.966 | vrrp-primary log | script,info networka missed-advertisements end |
| 65.971 | switch log | marker 'networka missed-advertisements end' written on switch1, vrrp-backup, vrrp-primary |
