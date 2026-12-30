# PASS — baseline

Verify VRRP ownership, virtual address reachability, and independent traffic through both MLAG peers before applying a fault.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Steady traffic

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 288 of 288 delivered pings.

## Frame counts · Steady traffic

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 140 | 4.522085 | 33.518664 | 33.518664 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 140 | 4.522078 | 33.518666 | 33.518666 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 160 frames (80 from 52:54:00:16:3b:01, 80 from 52:54:00:1c:7e:01), most in 10 s: 50, from 8.52288 s (Steady traffic), most in 1 s: 8 · pass.
- switch2:eth1 · 160 frames (80 from 52:54:00:16:3b:01, 80 from 52:54:00:1c:7e:01), most in 10 s: 50, from 8.52287 s (Steady traffic), most in 1 s: 8 · pass.

## Bridge host entries

**pass**
- switch1 · 59 samples across 1 steps, longest interval 0.500173 s.
- switch2 · 59 samples across 1 steps, longest interval 0.500218 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | MNDP 2 |
| switch1:eth2 | 00:00:5e:00:01:14 | CDP 1, LLDP 1, VRRP 30 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch2:eth1 | 00:00:5e:00:01:14 | CDP 1, VRRP 30 |
| switch2:eth2 | 00:00:5e:00:01:14 | MNDP 2 |
| switch2:eth3 | 00:00:5e:00:01:14 | 0 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.216558 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.216747 | switch2:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.217027 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.217287 | switch2:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.218206 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.218431 | switch2:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.219226 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.219415 | switch2:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.220629 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.221026 | switch2:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.221532 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.221958 | switch2:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.222758 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.222981 | switch2:eth1 | 34 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.223786 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.224004 | switch2:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.224905 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.225132 | switch2:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.225595 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.225864 | switch2:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.226699 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.226873 | switch2:eth1 | 48 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.227159 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.227372 | switch2:eth1 | 51 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.228225 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.228375 | switch2:eth1 | 54 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.229339 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.229554 | switch2:eth1 | 57 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.230456 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.230676 | switch2:eth1 | 60 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.231579 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.231788 | switch2:eth1 | 64 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.232735 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.232970 | switch2:eth1 | 67 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.233859 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.234024 | switch2:eth1 | 70 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.234961 | switch1:eth2 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.235181 | switch2:eth1 | 73 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 23.235689 | switch1:eth2 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.235867 | switch2:eth1 | 76 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 30.023555 | switch2:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 55da33c71b4cdc10 |
| 30.023567 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 42614951f76695fb |
| 30.023611 | switch1:eth2 | 33 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 30.023655 | switch1:eth2 | 34 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:91:02:00 | 0a948b4d1d10cff8 |
| 30.023794 | switch2:eth1 | 100 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 30.024099 | switch1:eth1 | 71 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 73326c22d1113c94 |
| 30.024106 | switch1:eth1 | 72 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 56709c4e5f53054c |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 69 samples, 0 unreachable, longest interval 0.500095 s.
- vrrp-backup · 69 samples, 0 unreachable, longest interval 0.500078 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.593 | test | baseline started in lab small-rstp-vrrp |
| -6.004 | state | lab state before the test, try 1: fail |
| -0.718 | state | lab state before the test, try 2: pass |
| -0.691 | switch1 log | script,info networka baseline start |
| -0.663 | switch2 log | script,info networka baseline start |
| -0.635 | vrrp-backup log | script,info networka baseline start |
| -0.587 | vrrp-primary log | script,info networka baseline start |
| -0.586 | switch log | marker 'networka baseline start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.334 | state | check before the steps: pass |
| -0.334 | state | All four CHRs run the selected RouterOS build. pass |
| -0.334 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.334 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.334 | state | Both peers use the selected fallback setting. pass |
| -0.334 | state | The two router bonds can collect and distribute on both members. pass |
| -0.334 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.334 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.334 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.334 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.333 | vrrp-primary VRRP | master (read ended at -0.300 s) |
| -0.333 | vrrp-backup VRRP | backup (read ended at -0.290 s) |
| -0.161 | capture | started at host4:bond0 |
| -0.160 | capture | started at host4:eth1 |
| -0.160 | capture | started at host5:bond0 |
| -0.160 | capture | started at host5:eth1 |
| -0.160 | capture | started at host5:eth2 |
| -0.110 | capture | started at host3:bond0 |
| -0.110 | capture | started at host4:eth2 |
| -0.110 | capture | started at switch1:eth1 |
| -0.110 | capture | started at switch2:eth1 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.899 | quiet window | clean |
| 3.899 | state | watching bridge host entries on switch1, switch2 |
| 3.900 | step | Steady traffic |
| 4.399 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.403 s) |
| 4.400 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.403 s) |
| 33.900 | state | bridge host-entry sampling stopped |
| 33.901 | state | VRRP sampling stopped |
| 33.901 | steps | last step ended |
| 34.786 | state | check after the steps: pass |
| 34.786 | state | All four CHRs run the selected RouterOS build. pass |
| 34.786 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 34.786 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 34.786 | state | Both peers use the selected fallback setting. pass |
| 34.786 | state | The two router bonds can collect and distribute on both members. pass |
| 34.786 | state | Both bond members of all three hosts can collect and distribute. pass |
| 34.786 | state | The primary owns the VRRP address and the backup is ready. pass |
| 34.786 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 34.786 | streams | measurement ended; captures wait for final replies |
| 35.320 | stopped | captures and streams stopped |
| 35.360 | switch1 log | script,info networka baseline end |
| 35.384 | switch2 log | script,info networka baseline end |
| 35.413 | vrrp-backup log | script,info networka baseline end |
| 35.461 | vrrp-primary log | script,info networka baseline end |
| 35.463 | switch log | marker 'networka baseline end' written on switch1, switch2, vrrp-backup, vrrp-primary |
