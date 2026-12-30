# PASS — backup-reboot

Check for an announcement from the returning VRRP backup without bonding or MLAG.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the backup | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Observe after recovery | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Observe after recovery | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of vrrp-backup

Reboot the backup · pass

- Uptime before dispatch was 60 s. The switch reported 5 s at +7.21315 s.
- Full lab state was pass at +7.81909 s, against a 180 s limit.

## Bridge host entries

**pass**
- switch1 · 356 samples across 3 steps, longest interval 0.500245 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the backup | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Observe after recovery | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 3, CDP 5, LLDP 5, MNDP 12, VRRP 178 |
| switch1:eth2 | 00:00:5e:00:01:14 | 0 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 3.740988 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.742076 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.743158 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.744062 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.745162 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.746258 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.747393 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.748507 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.749625 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.750746 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.751878 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.752992 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.753570 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.754160 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.755304 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.756412 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.757532 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.758627 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.123315 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8ae7def590848471 |
| 21.123347 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9cd799cd0669f117 |
| 21.759737 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.760846 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 33.219551 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 175a7e46eb672c2b |
| 33.219569 | switch1:eth1 | 44 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 559826040d8fe14d |
| 33.219587 | switch1:eth1 | 45 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.219594 | switch1:eth1 | 46 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:ea:28:00 | 1b29cc5b20f80003 |
| 53.549926 | switch1:eth1 | 67 | 00:00:5e:00:01:14 | aa:c1:ab:3c:6b:0e | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:3c:6b:0e | 3fa52759a57b5eab |
| 63.216353 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5ee1c0fff0566af3 |
| 63.216370 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 983d0cb38107cd27 |
| 63.216391 | switch1:eth1 | 80 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.216401 | switch1:eth1 | 81 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:ea:28:00 | 1b29cc5b20f80003 |
| 93.219712 | switch1:eth1 | 112 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ad3ddc2a8eca5ef6 |
| 93.219729 | switch1:eth1 | 113 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 13eb5bcb7bf99171 |
| 93.219755 | switch1:eth1 | 114 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 93.219765 | switch1:eth1 | 115 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:ea:28:00 | 1b29cc5b20f80003 |
| 106.798786 | switch1:eth1 | 129 | 00:00:5e:00:01:14 | aa:c1:ab:3c:6b:0e | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:3c:6b:0e | 3fa52759a57b5eab |
| 123.219488 | switch1:eth1 | 147 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1de1d0bda9e14125 |
| 123.219509 | switch1:eth1 | 148 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 26e97cb6fa46028d |
| 123.219528 | switch1:eth1 | 149 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 123.219538 | switch1:eth1 | 150 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:ea:28:00 | 1b29cc5b20f80003 |
| 153.224291 | switch1:eth1 | 181 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | bf633b60c956706e |
| 153.224305 | switch1:eth1 | 182 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4dd4a4a59e8a785a |
| 153.224330 | switch1:eth1 | 183 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 153.224337 | switch1:eth1 | 184 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:ea:28:00 | 1b29cc5b20f80003 |
| 160.045996 | switch1:eth1 | 192 | 00:00:5e:00:01:14 | aa:c1:ab:3c:6b:0e | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:3c:6b:0e | 3fa52759a57b5eab |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 364 samples, 0 unreachable, longest interval 0.500221 s.
- vrrp-backup · 354 samples, 2 unreachable, longest interval 5.49999 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.180 | test | backup-reboot started in lab vrrp-plain |
| -0.576 | state | lab state before the test, try 1: pass |
| -0.537 | switch1 log | script,info networka backup-reboot start |
| -0.505 | vrrp-backup log | script,info networka backup-reboot start |
| -0.459 | vrrp-primary log | script,info networka backup-reboot start |
| -0.457 | switch log | marker 'networka backup-reboot start' written on switch1, vrrp-backup, vrrp-primary |
| -0.221 | state | check before the steps: pass |
| -0.221 | state | All three CHRs run the selected RouterOS build. pass |
| -0.221 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.221 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.221 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.221 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.221 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.221 | vrrp-primary VRRP | master (read ended at -0.178 s) |
| -0.220 | vrrp-backup VRRP | backup (read ended at -0.196 s) |
| -0.116 | capture | started at host3:eth1 |
| -0.064 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.064 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.717 | quiet window | clean |
| 3.717 | state | watching bridge host entries on switch1 |
| 3.717 | step | Steady traffic |
| 3.717 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.721 s) |
| 13.718 | step | Reboot the backup |
| 13.804 | reboot | dispatching the reboot to vrrp-backup |
| 13.890 | reboot | vrrp-backup command returned: accepted |
| 14.280 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.281 s) |
| 20.280 | vrrp-backup VRRP | backup (read ended at 20.500 s) |
| 21.623 | recovery | full lab state after reboot of vrrp-backup: pass |
| 31.624 | step | Observe after recovery |
| 53.550 | switch1:eth1 ingress #67 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:3c:6b:0e |
| 106.799 | switch1:eth1 ingress #129 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:3c:6b:0e |
| 160.046 | switch1:eth1 ingress #192 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:3c:6b:0e |
| 181.624 | state | bridge host-entry sampling stopped |
| 181.625 | state | VRRP sampling stopped |
| 181.625 | steps | last step ended |
| 182.480 | state | check after the steps: pass |
| 182.480 | state | All three CHRs run the selected RouterOS build. pass |
| 182.480 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 182.480 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 182.480 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 182.480 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 182.481 | streams | measurement ended; captures wait for final replies |
| 183.007 | stopped | captures and streams stopped |
| 183.038 | switch1 log | script,info networka backup-reboot end |
| 183.076 | vrrp-backup log | script,info networka backup-reboot end |
| 183.122 | vrrp-primary log | script,info networka backup-reboot end |
| 183.126 | switch log | marker 'networka backup-reboot end' written on switch1, vrrp-backup, vrrp-primary |
