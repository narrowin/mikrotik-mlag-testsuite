# FAIL — backup-reboot

Reboot the VRRP backup and measure virtual MAC placement and traffic while the original VRRP primary is in service.

- Step Reboot the VRRP backup is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from bond-vrrp-primary. switch2 learned 00:00:5e:00:01:14 away from bond-vrrp-primary

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.312018 to 0.522799 s | fail |
| After the backup rejoins | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the backup rejoins | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the backup rejoins | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of vrrp-backup

Reboot the VRRP backup · pass

- Uptime before dispatch was 67 s. The switch reported 6 s at +9.36709 s.
- Full lab state was pass at +17.3769 s, against a 180 s limit.

## Path check · Steady traffic

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Frame counts · Steady traffic

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 46 | 4.895809 | 13.906291 | 13.906291 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 46 | 4.895825 | 13.906301 | 13.906301 | pass |

## Frame counts · After the backup rejoins

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 570 | 41.89626 | 160.916661 | 160.916661 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 570 | 41.896284 | 160.916674 | 160.916674 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 161.896003 | 190.916887 | 190.916887 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 161.896018 | 190.916901 | 190.916901 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 914 frames (457 from 52:54:00:08:1f:01, 457 from 52:54:00:bf:9c:01), most in 10 s: 54, from 21.895 s (Reboot the VRRP backup), most in 1 s: 12 · pass.
- switch2:eth1 · 914 frames (457 from 52:54:00:08:1f:01, 457 from 52:54:00:bf:9c:01), most in 10 s: 54, from 21.895 s (Reboot the VRRP backup), most in 1 s: 12 · pass.

## Bridge host entries

**fail**
- switch1 · 374 samples across 4 steps, longest interval 0.500741 s.
- switch2 · 374 samples across 4 steps, longest interval 0.50045 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the VRRP backup | bond-vrrp-primary | bond-vrrp-primary | 2 | 0 | 1 |
| switch1 | 00:00:5e:00:01:14 | After the backup rejoins | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Reboot the VRRP backup | bond-vrrp-primary | bond-vrrp-primary | 2 | 0 | 1 |
| switch2 | 00:00:5e:00:01:14 | After the backup rejoins | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 1, MNDP 16 |
| switch1:eth2 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 188 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch2:eth1 | 00:00:5e:00:01:14 | CDP 6, VRRP 188 |
| switch2:eth2 | 00:00:5e:00:01:14 | ARP 5, MNDP 16 |
| switch2:eth3 | 00:00:5e:00:01:14 | ARP 1 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 31.520574 to 32.025858 | switch2:eth3 #1 (other switch, between reads) |
| switch2 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 31.521709 to 32.027075 | switch2:eth3 #1 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 32.020650 to 32.525672 | switch1:eth2 #35 (local, between reads) |
| switch2 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 32.021780 to 32.526556 | switch1:eth2 #35 (other switch, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.238909 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.239174 | switch2:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.240015 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.240325 | switch2:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.241111 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.241340 | switch2:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.242179 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.242506 | switch2:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.243259 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.243552 | switch2:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.243666 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.243947 | switch2:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.244737 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.244973 | switch2:eth1 | 35 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.245605 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.245837 | switch2:eth1 | 38 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.246690 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.246969 | switch2:eth1 | 41 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.247752 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.248027 | switch2:eth1 | 44 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.248848 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.249122 | switch2:eth1 | 48 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.249945 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.250579 | switch2:eth1 | 51 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.251037 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.251344 | switch2:eth1 | 54 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.252120 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.252465 | switch2:eth1 | 57 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.253229 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.253468 | switch2:eth1 | 60 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.253632 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.253845 | switch2:eth1 | 65 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.254719 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.254992 | switch2:eth1 | 68 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.255588 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.255871 | switch2:eth1 | 71 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.256661 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.256912 | switch2:eth1 | 74 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.830643 | switch2:eth2 | 2 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 933896a516579246 |
| 22.830686 | switch2:eth2 | 3 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | e6bf7958338ae9b5 |
| 22.831098 | switch1:eth1 | 52 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3d7762bbd49b712a |
| 22.831149 | switch1:eth1 | 53 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | e2bec83b35475bc2 |
| 23.257752 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.258045 | switch2:eth1 | 77 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 26.706010 | switch2:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1596f8cc26521c2e |
| 26.706069 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1476a8780175b4d8 |
| 26.706117 | switch1:eth2 | 28 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 26.706168 | switch1:eth2 | 29 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:2d:72:00 | 493010cb7561edc4 |
| 26.706286 | switch1:eth1 | 64 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | b028262b8716e3d9 |
| 26.706622 | switch1:eth1 | 65 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8798f6299813d653 |
| 26.706802 | switch2:eth1 | 89 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 31.856557 | switch2:eth3 | 1 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 31.856819 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 46 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | 07fc4c4946010f0d |
| 31.856942 | switch1:eth1 | 80 | 52:54:00:08:1f:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 | d9b1016902455d62 |
| 31.857439 | switch2:eth1 | 109 | 52:54:00:bf:9c:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 | ba6b87cf19d66705 |
| 32.266594 | switch1:eth2 | 35 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 32.266984 | switch2:eth1 | 111 | 52:54:00:bf:9c:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | 6280c5d5391d8c15 |
| 32.267479 | switch1:eth1 | 83 | 52:54:00:08:1f:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | bc0155b1dc12548a |
| 33.264938 | switch2:eth1 | 113 | 52:54:00:bf:9c:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | 6280c5d5391d8c15 |
| 33.275248 | switch1:eth1 | 85 | 52:54:00:08:1f:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | bc0155b1dc12548a |
| 35.840785 | switch2:eth2 | 6 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 53.058506 | switch2:eth2 | 7 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 64c2610edbfe58dd |
| 53.058554 | switch2:eth2 | 8 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 70f6114c584b4f18 |
| 53.058871 | switch1:eth1 | 131 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 907cf21be2a7b42b |
| 53.059051 | switch1:eth1 | 132 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7072f07a68d839ad |
| 56.704605 | switch2:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3499c4defbffe896 |
| 56.704639 | switch2:eth2 | 10 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 71365b4b7376bd09 |
| 56.704659 | switch1:eth2 | 60 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 56.704797 | switch1:eth2 | 61 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:2d:72:00 | 493010cb7561edc4 |
| 56.705270 | switch1:eth1 | 141 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8cccb2b743e1ce7e |
| 56.705312 | switch1:eth1 | 142 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c9ad0886cfe16490 |
| 56.705545 | switch2:eth1 | 192 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 71.680944 | switch2:eth2 | 11 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 86.715589 | switch1:eth2 | 92 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 86.715610 | switch1:eth2 | 93 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:2d:72:00 | 493010cb7561edc4 |
| 86.715683 | switch2:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | b44b153335459f0a |
| 86.715696 | switch2:eth2 | 13 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 615c398d0e53700f |
| 86.716045 | switch2:eth1 | 294 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 86.716532 | switch1:eth1 | 214 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5c740f89e99ab7ca |
| 86.716588 | switch1:eth1 | 215 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 980c3797976f5d02 |
| 107.520840 | switch2:eth2 | 14 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 116.708214 | switch2:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | c90a347a22f344b9 |
| 116.708283 | switch2:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 110010125574cbb4 |
| 116.708329 | switch1:eth2 | 124 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 116.708356 | switch1:eth2 | 125 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:2d:72:00 | 493010cb7561edc4 |
| 116.708642 | switch2:eth1 | 397 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 116.709026 | switch1:eth1 | 288 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1e56e2ca148678ad |
| 116.709088 | switch1:eth1 | 289 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 0e8e61964d572cf4 |
| 143.360830 | switch2:eth2 | 17 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 146.703917 | switch2:eth2 | 18 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8feaf38fa0bc0cca |
| 146.703947 | switch2:eth2 | 19 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 42516afeb6738d8f |
| 146.703998 | switch1:eth2 | 156 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 146.704035 | switch1:eth2 | 157 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:2d:72:00 | 493010cb7561edc4 |
| 146.704526 | switch2:eth1 | 499 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 146.704908 | switch1:eth1 | 361 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | adab86bf1d4a985d |
| 146.705020 | switch1:eth1 | 362 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c8584767b3d65815 |
| 176.707781 | switch2:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8f24ada930dcaa35 |
| 176.707800 | switch2:eth2 | 21 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | fabc67b88af711ca |
| 176.707841 | switch1:eth2 | 188 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 176.707866 | switch1:eth2 | 189 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:2d:72:00 | 493010cb7561edc4 |
| 176.708082 | switch2:eth1 | 602 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 176.708652 | switch1:eth1 | 435 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7dc688cb325d2eb9 |
| 176.708735 | switch1:eth1 | 436 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 96d13b9cbaa3e3c0 |
| 179.200798 | switch2:eth2 | 22 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 384 samples, 0 unreachable, longest interval 0.502272 s.
- vrrp-backup · 368 samples, 2 unreachable, longest interval 5.50004 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 384 samples, 0 unreachable, longest interval 0.500288 s.
- switch2 · 384 samples, 0 unreachable, longest interval 0.500308 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the VRRP backup**: first state other than connected: none; first unreachable sample: none; traffic back: host4-to-host5-via-switch1 no outage, host4-to-host5-via-switch2 no outage, virtual-address at 32.233 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.290 | 3.710 | 219 | 157 |
| switch1 | ether2 | -0.290 | 3.710 | 46 | 33 |
| switch1 | ether3 | -0.290 | 3.710 | 24 | 61 |
| switch1 | ether4 | -0.290 | 3.710 | 34 | 12 |
| switch1 | ether5 | -0.290 | 3.710 | 68 | 13 |
| switch1 | ether6 | -0.290 | 3.710 | 51 | 47 |
| switch1 | ether7 | -0.290 | 3.710 | 51 | 47 |
| switch1 | bond-vrrp-backup | -0.290 | 3.710 | 34 | 12 |
| switch1 | bond-vrrp-primary | -0.290 | 3.710 | 24 | 61 |
| switch1 | bridge | -0.290 | 3.710 | 0 | 3 |
| switch1 | host3 | -0.290 | 3.710 | 68 | 13 |
| switch1 | host4 | -0.290 | 3.710 | 51 | 47 |
| switch1 | host5 | -0.290 | 3.710 | 51 | 47 |
| switch1 | lo | -0.290 | 3.710 | 1 | 1 |
| switch1 | mgmt | -0.290 | 3.710 | 221 | 153 |
| switch2 | ether1 | -0.289 | 3.711 | 201 | 147 |
| switch2 | ether2 | -0.289 | 3.711 | 31 | 44 |
| switch2 | ether3 | -0.289 | 3.711 | 54 | 16 |
| switch2 | ether4 | -0.289 | 3.711 | 23 | 12 |
| switch2 | ether5 | -0.289 | 3.711 | 23 | 46 |
| switch2 | ether6 | -0.289 | 3.711 | 49 | 46 |
| switch2 | ether7 | -0.289 | 3.711 | 49 | 46 |
| switch2 | bond-vrrp-backup | -0.289 | 3.711 | 23 | 12 |
| switch2 | bond-vrrp-primary | -0.289 | 3.711 | 54 | 16 |
| switch2 | bridge | -0.289 | 3.711 | 0 | 3 |
| switch2 | host3 | -0.289 | 3.711 | 23 | 46 |
| switch2 | host4 | -0.289 | 3.711 | 49 | 46 |
| switch2 | host5 | -0.289 | 3.711 | 49 | 46 |
| switch2 | lo | -0.289 | 3.711 | 1 | 1 |
| switch2 | mgmt | -0.289 | 3.711 | 205 | 145 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.710 | 13.710 | 298 | 234 |
| switch1 | ether2 | 3.710 | 13.710 | 37 | 24 |
| switch1 | ether3 | 3.710 | 13.710 | 11 | 115 |
| switch1 | ether4 | 3.710 | 13.710 | 20 | 9 |
| switch1 | ether5 | 3.710 | 13.710 | 115 | 10 |
| switch1 | ether6 | 3.710 | 13.710 | 106 | 106 |
| switch1 | ether7 | 3.710 | 13.710 | 106 | 106 |
| switch1 | bond-vrrp-backup | 3.710 | 13.710 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.710 | 13.710 | 11 | 115 |
| switch1 | host3 | 3.710 | 13.710 | 115 | 10 |
| switch1 | host4 | 3.710 | 13.710 | 106 | 106 |
| switch1 | host5 | 3.710 | 13.710 | 106 | 106 |
| switch1 | mgmt | 3.710 | 13.710 | 298 | 233 |
| switch2 | ether1 | 3.711 | 13.711 | 269 | 208 |
| switch2 | ether2 | 3.711 | 13.711 | 22 | 34 |
| switch2 | ether3 | 3.711 | 13.711 | 96 | 8 |
| switch2 | ether4 | 3.711 | 13.711 | 9 | 9 |
| switch2 | ether5 | 3.711 | 13.711 | 8 | 95 |
| switch2 | ether6 | 3.711 | 13.711 | 95 | 95 |
| switch2 | ether7 | 3.711 | 13.711 | 95 | 95 |
| switch2 | bond-vrrp-backup | 3.711 | 13.711 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.711 | 13.711 | 96 | 8 |
| switch2 | host3 | 3.711 | 13.711 | 8 | 95 |
| switch2 | host4 | 3.711 | 13.711 | 95 | 95 |
| switch2 | host5 | 3.711 | 13.711 | 95 | 95 |
| switch2 | mgmt | 3.711 | 13.711 | 267 | 208 |

**Reboot the VRRP backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.710 | 41.210 | 865 | 679 |
| switch1 | ether2 | 13.710 | 41.210 | 124 | 82 |
| switch1 | ether3 | 13.710 | 41.210 | 49 | 317 |
| switch1 | ether4 | 13.710 | 41.210 | 61 | 42 |
| switch1 | ether5 | 13.710 | 41.210 | 337 | 28 |
| switch1 | ether6 | 13.710 | 41.210 | 290 | 287 |
| switch1 | ether7 | 13.710 | 41.210 | 290 | 287 |
| switch1 | bond-vrrp-backup | 13.710 | 41.210 | 61 | 42 |
| switch1 | bond-vrrp-primary | 13.710 | 41.210 | 49 | 317 |
| switch1 | bridge | 13.710 | 41.210 | 0 | 3 |
| switch1 | host3 | 13.710 | 41.210 | 337 | 28 |
| switch1 | host4 | 13.710 | 41.210 | 290 | 287 |
| switch1 | host5 | 13.710 | 41.210 | 290 | 287 |
| switch1 | lo | 13.710 | 41.210 | 1 | 1 |
| switch1 | mgmt | 13.710 | 41.210 | 867 | 679 |
| switch2 | ether1 | 13.711 | 41.211 | 882 | 713 |
| switch2 | ether2 | 13.711 | 41.211 | 84 | 127 |
| switch2 | ether3 | 13.711 | 41.211 | 301 | 35 |
| switch2 | ether4 | 13.711 | 41.211 | 42 | 29 |
| switch2 | ether5 | 13.711 | 41.211 | 43 | 297 |
| switch2 | ether6 | 13.711 | 41.211 | 299 | 296 |
| switch2 | ether7 | 13.711 | 41.211 | 299 | 296 |
| switch2 | bond-vrrp-backup | 13.711 | 41.211 | 42 | 29 |
| switch2 | bond-vrrp-primary | 13.711 | 41.211 | 301 | 35 |
| switch2 | bridge | 13.711 | 41.211 | 0 | 3 |
| switch2 | host3 | 13.711 | 41.211 | 43 | 297 |
| switch2 | host4 | 13.711 | 41.211 | 299 | 296 |
| switch2 | host5 | 13.711 | 41.211 | 299 | 296 |
| switch2 | lo | 13.711 | 41.211 | 1 | 1 |
| switch2 | mgmt | 13.711 | 41.211 | 884 | 713 |

**After the backup rejoins**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.210 | 161.210 | 3579 | 2759 |
| switch1 | ether2 | 41.210 | 161.210 | 456 | 339 |
| switch1 | ether3 | 41.210 | 161.210 | 147 | 1410 |
| switch1 | ether4 | 41.210 | 161.210 | 267 | 126 |
| switch1 | ether5 | 41.210 | 161.210 | 1436 | 121 |
| switch1 | ether6 | 41.210 | 161.210 | 1286 | 1272 |
| switch1 | ether7 | 41.210 | 161.210 | 1286 | 1272 |
| switch1 | bond-vrrp-backup | 41.210 | 161.210 | 267 | 126 |
| switch1 | bond-vrrp-primary | 41.210 | 161.210 | 147 | 1410 |
| switch1 | bridge | 41.210 | 161.210 | 0 | 12 |
| switch1 | host3 | 41.210 | 161.210 | 1436 | 121 |
| switch1 | host4 | 41.210 | 161.210 | 1286 | 1272 |
| switch1 | host5 | 41.210 | 161.210 | 1286 | 1272 |
| switch1 | lo | 41.210 | 161.210 | 4 | 4 |
| switch1 | mgmt | 41.210 | 161.210 | 3587 | 2766 |
| switch2 | ether1 | 41.211 | 161.211 | 3541 | 2770 |
| switch2 | ether2 | 41.211 | 161.211 | 339 | 456 |
| switch2 | ether3 | 41.211 | 161.211 | 1300 | 140 |
| switch2 | ether4 | 41.211 | 161.211 | 153 | 127 |
| switch2 | ether5 | 41.211 | 161.211 | 171 | 1273 |
| switch2 | ether6 | 41.211 | 161.211 | 1284 | 1270 |
| switch2 | ether7 | 41.211 | 161.211 | 1284 | 1270 |
| switch2 | bond-vrrp-backup | 41.211 | 161.211 | 153 | 127 |
| switch2 | bond-vrrp-primary | 41.211 | 161.211 | 1300 | 140 |
| switch2 | bridge | 41.211 | 161.211 | 0 | 12 |
| switch2 | host3 | 41.211 | 161.211 | 171 | 1273 |
| switch2 | host4 | 41.211 | 161.211 | 1284 | 1270 |
| switch2 | host5 | 41.211 | 161.211 | 1284 | 1270 |
| switch2 | lo | 41.211 | 161.211 | 4 | 4 |
| switch2 | mgmt | 41.211 | 161.211 | 3549 | 2777 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 161.210 | 191.211 | 891 | 687 |
| switch1 | ether2 | 161.210 | 191.211 | 113 | 84 |
| switch1 | ether3 | 161.210 | 191.211 | 36 | 352 |
| switch1 | ether4 | 161.210 | 191.211 | 66 | 31 |
| switch1 | ether5 | 161.210 | 191.211 | 358 | 30 |
| switch1 | ether6 | 161.210 | 191.211 | 320 | 317 |
| switch1 | ether7 | 161.210 | 191.211 | 320 | 317 |
| switch1 | bond-vrrp-backup | 161.210 | 191.211 | 66 | 31 |
| switch1 | bond-vrrp-primary | 161.210 | 191.211 | 36 | 352 |
| switch1 | bridge | 161.210 | 191.211 | 0 | 3 |
| switch1 | host3 | 161.210 | 191.211 | 358 | 30 |
| switch1 | host4 | 161.210 | 191.211 | 320 | 317 |
| switch1 | host5 | 161.210 | 191.211 | 320 | 317 |
| switch1 | lo | 161.210 | 191.211 | 1 | 1 |
| switch1 | mgmt | 161.210 | 191.211 | 893 | 689 |
| switch2 | ether1 | 161.211 | 191.211 | 886 | 684 |
| switch2 | ether2 | 161.211 | 191.211 | 84 | 113 |
| switch2 | ether3 | 161.211 | 191.211 | 326 | 34 |
| switch2 | ether4 | 161.211 | 191.211 | 37 | 31 |
| switch2 | ether5 | 161.211 | 191.211 | 41 | 319 |
| switch2 | ether6 | 161.211 | 191.211 | 320 | 317 |
| switch2 | ether7 | 161.211 | 191.211 | 320 | 317 |
| switch2 | bond-vrrp-backup | 161.211 | 191.211 | 37 | 31 |
| switch2 | bond-vrrp-primary | 161.211 | 191.211 | 326 | 34 |
| switch2 | bridge | 161.211 | 191.211 | 0 | 3 |
| switch2 | host3 | 161.211 | 191.211 | 41 | 319 |
| switch2 | host4 | 161.211 | 191.211 | 320 | 317 |
| switch2 | host5 | 161.211 | 191.211 | 320 | 317 |
| switch2 | lo | 161.211 | 191.211 | 1 | 1 |
| switch2 | mgmt | 161.211 | 191.211 | 888 | 685 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 959 samples, 0 unreachable, longest interval 0.209975 s.
- host5 · 959 samples, 0 unreachable, longest interval 0.211034 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.088 | 3.914 | 43 | 43 |
| host4 | eth2 | -0.088 | 3.914 | 43 | 43 |
| host5 | eth1 | -0.089 | 3.913 | 43 | 43 |
| host5 | eth2 | -0.089 | 3.913 | 43 | 43 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.914 | 13.919 | 107 | 106 |
| host4 | eth2 | 3.914 | 13.919 | 106 | 105 |
| host5 | eth1 | 3.913 | 13.919 | 107 | 106 |
| host5 | eth2 | 3.913 | 13.919 | 106 | 105 |

**Reboot the VRRP backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.919 | 41.340 | 291 | 295 |
| host4 | eth2 | 13.919 | 41.340 | 290 | 294 |
| host5 | eth1 | 13.919 | 41.341 | 291 | 295 |
| host5 | eth2 | 13.919 | 41.341 | 290 | 294 |

**After the backup rejoins**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 41.340 | 161.396 | 1271 | 1285 |
| host4 | eth2 | 41.340 | 161.396 | 1269 | 1283 |
| host5 | eth1 | 41.341 | 161.396 | 1271 | 1285 |
| host5 | eth2 | 41.341 | 161.396 | 1269 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 161.396 | 191.410 | 318 | 321 |
| host4 | eth2 | 161.396 | 191.410 | 318 | 322 |
| host5 | eth1 | 161.396 | 191.410 | 317 | 320 |
| host5 | eth2 | 161.396 | 191.410 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.353 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.683 | state | lab state before the test, try 1: pass |
| -0.648 | switch1 log | script,info networka backup-reboot start |
| -0.611 | switch2 log | script,info networka backup-reboot start |
| -0.584 | vrrp-backup log | script,info networka backup-reboot start |
| -0.545 | vrrp-primary log | script,info networka backup-reboot start |
| -0.537 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.291 | state | check before the steps: pass |
| -0.291 | state | All four CHRs run the selected RouterOS build. pass |
| -0.291 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.291 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.291 | state | Both peers use the selected fallback setting. pass |
| -0.291 | state | The two router bonds can collect and distribute on both members. pass |
| -0.291 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.291 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.291 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.290 | state | watching MLAG state on switch1, switch2 |
| -0.290 | state | watching host bonds on host4, host5 |
| -0.290 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.290 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.289 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.289 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bf:9c:06 |
| -0.289 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bf:9c:06 |
| -0.288 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bf:9c:05 |
| -0.288 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bf:9c:05 |
| -0.288 | vrrp-primary VRRP | master (read ended at -0.245 s) |
| -0.287 | vrrp-backup VRRP | backup (read ended at -0.242 s) |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at host4:bond0 |
| -0.064 | capture | started at host4:eth1 |
| -0.063 | capture | started at host4:eth2 |
| -0.063 | capture | started at host5:bond0 |
| -0.063 | capture | started at host5:eth1 |
| -0.063 | capture | started at host5:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.015 | quiet window | clean |
| 4.015 | state | watching bridge host entries on switch1, switch2 |
| 4.016 | step | Steady traffic |
| 4.515 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.521 s) |
| 4.516 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.520 s) |
| 14.016 | step | Reboot the VRRP backup |
| 14.106 | reboot | dispatching the reboot to vrrp-backup |
| 14.149 | reboot | vrrp-backup command returned: accepted |
| 14.213 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.215 s) |
| 20.213 | vrrp-backup VRRP | backup (read ended at 23.505 s) |
| 24.990 | recovery | full lab state after reboot of vrrp-backup: fail |
| 26.856 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 27.213 | vrrp-backup VRRP | master (read ended at 27.256 s) |
| 30.265 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 30.713 | vrrp-backup VRRP | backup (read ended at 30.746 s) |
| 31.483 | recovery | full lab state after reboot of vrrp-backup: pass |
| 31.857 | switch2:eth3 ingress #1 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 31.857 | switch1:eth1 ingress #79 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 31.857 | switch1:eth1 ingress #80 | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 |
| 31.857 | switch2:eth1 ingress #109 | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 |
| 31.920 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.523 s, reply absent at source; lost requests seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4; lost replies seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4 |
| 32.021 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 32.026 s) |
| 32.022 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 32.027 s) |
| 32.267 | switch1:eth2 ingress #35 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 32.267 | switch2:eth1 ingress #111 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 32.267 | switch1:eth1 ingress #83 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 32.521 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.526 s) |
| 32.522 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.527 s) |
| 33.265 | switch2:eth1 ingress #113 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 33.275 | switch1:eth1 ingress #85 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 35.841 | switch2:eth2 ingress #6 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 41.483 | step | After the backup rejoins |
| 71.681 | switch2:eth2 ingress #11 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 107.521 | switch2:eth2 ingress #14 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 143.361 | switch2:eth2 ingress #17 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 161.483 | step | Final observation |
| 179.201 | switch2:eth2 ingress #22 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 191.484 | state | bridge host-entry sampling stopped |
| 191.485 | state | MLAG-state sampling stopped |
| 191.485 | state | host-bond sampling stopped |
| 191.485 | state | VRRP sampling stopped |
| 191.485 | steps | last step ended |
| 192.355 | state | check after the steps: pass |
| 192.355 | state | All four CHRs run the selected RouterOS build. pass |
| 192.355 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 192.355 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 192.355 | state | Both peers use the selected fallback setting. pass |
| 192.355 | state | The two router bonds can collect and distribute on both members. pass |
| 192.355 | state | Both bond members of all three hosts can collect and distribute. pass |
| 192.355 | state | The primary owns the VRRP address and the backup is ready. pass |
| 192.355 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 192.355 | streams | measurement ended; captures wait for final replies |
| 192.883 | stopped | captures and streams stopped |
| 192.920 | switch1 log | script,info networka backup-reboot end |
| 192.958 | switch2 log | script,info networka backup-reboot end |
| 192.990 | vrrp-backup log | script,info networka backup-reboot end |
| 193.021 | vrrp-primary log | script,info networka backup-reboot end |
| 193.025 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
