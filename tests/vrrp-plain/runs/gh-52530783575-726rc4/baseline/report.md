# PASS — baseline

Observe virtual MAC placement and the two addresses on one ordinary bridge.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Bridge host entries

**pass**
- switch1 · 60 samples across 1 steps, longest interval 0.500113 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | CDP 1, LLDP 1, MNDP 2, VRRP 30 |
| switch1:eth2 | 00:00:5e:00:01:14 | 0 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.118426 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.119117 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.120184 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.121278 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.121761 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.122859 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.123962 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.125078 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.126149 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.127258 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.128350 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.129169 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.130247 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.131343 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.131783 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.132864 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.134007 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.135124 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.136185 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.137279 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 31.496788 | switch1:eth1 | 39 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | e8e7f15fce70c801 |
| 31.496809 | switch1:eth1 | 40 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9a56ed46d641e5fc |
| 31.496828 | switch1:eth1 | 41 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 31.496850 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e9:d8:00 | a5e75d36dccd4e69 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 68 samples, 0 unreachable, longest interval 0.500098 s.
- vrrp-backup · 68 samples, 0 unreachable, longest interval 0.500245 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.196 | test | baseline started in lab vrrp-plain |
| -0.569 | state | lab state before the test, try 1: pass |
| -0.534 | switch1 log | script,info networka baseline start |
| -0.503 | vrrp-backup log | script,info networka baseline start |
| -0.469 | vrrp-primary log | script,info networka baseline start |
| -0.459 | switch log | marker 'networka baseline start' written on switch1, vrrp-backup, vrrp-primary |
| -0.211 | state | check before the steps: pass |
| -0.211 | state | All three CHRs run the selected RouterOS build. pass |
| -0.211 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.211 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.211 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.211 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.211 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.210 | vrrp-primary VRRP | master (read ended at -0.185 s) |
| -0.210 | vrrp-backup VRRP | backup (read ended at -0.184 s) |
| -0.056 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.730 | quiet window | clean |
| 3.730 | state | watching bridge host entries on switch1 |
| 3.730 | step | Steady traffic |
| 3.730 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.734 s) |
| 33.731 | state | bridge host-entry sampling stopped |
| 33.731 | state | VRRP sampling stopped |
| 33.731 | steps | last step ended |
| 34.590 | state | check after the steps: pass |
| 34.590 | state | All three CHRs run the selected RouterOS build. pass |
| 34.590 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 34.590 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 34.590 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 34.590 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 34.590 | streams | measurement ended; captures wait for final replies |
| 35.115 | stopped | captures and streams stopped |
| 35.141 | switch1 log | script,info networka baseline end |
| 35.180 | vrrp-backup log | script,info networka baseline end |
| 35.219 | vrrp-primary log | script,info networka baseline end |
| 35.223 | switch log | marker 'networka baseline end' written on switch1, vrrp-backup, vrrp-primary |
