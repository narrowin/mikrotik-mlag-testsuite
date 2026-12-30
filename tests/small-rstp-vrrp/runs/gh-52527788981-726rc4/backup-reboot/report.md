# PASS — backup-reboot

Reboot the VRRP backup and measure virtual MAC placement and traffic while the original VRRP primary is in service.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 60 s. The switch reported 4 s at +7.30337 s.
- Full lab state was pass at +15.6481 s, against a 180 s limit.

## Path check · Steady traffic

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 97 of 97 delivered pings.

## Frame counts · Steady traffic

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 3.971832 | 13.836528 | 13.836528 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 3.971826 | 13.836537 | 13.836537 | pass |

## Frame counts · After the backup rejoins

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 568 | 39.826114 | 158.837097 | 158.837097 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 568 | 39.826125 | 158.837102 | 158.837102 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 142 | 159.826032 | 188.856637 | 188.856637 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 142 | 159.826047 | 188.856642 | 188.856642 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 906 frames (453 from 52:54:00:33:1e:01, 453 from 52:54:00:cf:e4:01), most in 10 s: 56, from 3.82687 s (quiet window), most in 1 s: 16 · pass.
- switch2:eth1 · 906 frames (453 from 52:54:00:33:1e:01, 453 from 52:54:00:cf:e4:01), most in 10 s: 56, from 3.82688 s (quiet window), most in 1 s: 16 · pass.

## Bridge host entries

**pass**
- switch1 · 371 samples across 4 steps, longest interval 0.500694 s.
- switch2 · 371 samples across 4 steps, longest interval 0.500811 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the VRRP backup | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | After the backup rejoins | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Reboot the VRRP backup | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | After the backup rejoins | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | MNDP 16 |
| switch1:eth2 | 00:00:5e:00:01:14 | CDP 7, LLDP 7, VRRP 185 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch2:eth1 | 00:00:5e:00:01:14 | CDP 7, VRRP 185 |
| switch2:eth2 | 00:00:5e:00:01:14 | ARP 3, MNDP 16 |
| switch2:eth3 | 00:00:5e:00:01:14 | 0 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 3.970931 | switch2:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5e737291bfaed3a9 |
| 3.970949 | switch2:eth2 | 4 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5563409ff9d284eb |
| 3.970977 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 3.971044 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 3.971281 | switch2:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 3.971753 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 11aeaea778514797 |
| 3.971789 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 49e9b98d93cc9aaa |
| 4.731490 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.731696 | switch2:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.732250 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.732432 | switch2:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.733344 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.733580 | switch2:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.734432 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.734644 | switch2:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.735535 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.735748 | switch2:eth1 | 34 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.735800 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.735989 | switch2:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.736870 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.737096 | switch2:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.737963 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.738199 | switch2:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.739024 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.739325 | switch2:eth1 | 46 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.740102 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.740299 | switch2:eth1 | 49 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.741272 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.741511 | switch2:eth1 | 54 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.742222 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.742466 | switch2:eth1 | 57 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.743430 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.743700 | switch2:eth1 | 60 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.744434 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.744633 | switch2:eth1 | 63 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.745511 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.745689 | switch2:eth1 | 66 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.745765 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.746000 | switch2:eth1 | 70 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.747059 | switch1:eth2 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.747276 | switch2:eth1 | 73 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.748164 | switch1:eth2 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.748370 | switch2:eth1 | 76 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.749228 | switch1:eth2 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.749468 | switch2:eth1 | 79 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 23.750319 | switch1:eth2 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.750549 | switch2:eth1 | 82 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 33.967270 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | b9151d1b8ba7e5b8 |
| 33.967292 | switch2:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3d38149211357c35 |
| 33.967310 | switch1:eth2 | 39 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.967324 | switch1:eth2 | 40 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 33.967562 | switch2:eth1 | 120 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 33.967981 | switch1:eth1 | 86 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | e5e992234824afe9 |
| 33.968074 | switch1:eth1 | 87 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 90d12dac81dd596a |
| 47.423474 | switch2:eth2 | 7 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 51.198465 | switch2:eth2 | 8 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2fc9c1fe95db1417 |
| 51.198496 | switch2:eth2 | 9 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | fe18c85da108248c |
| 51.198712 | switch1:eth1 | 127 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4a6d4ffd594e73ab |
| 51.198787 | switch1:eth1 | 128 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 87523fc8184233f2 |
| 63.971998 | switch2:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ef01bef0093dc8aa |
| 63.972139 | switch2:eth2 | 11 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3307b6a8dc9cb27e |
| 63.972174 | switch1:eth2 | 71 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.972192 | switch1:eth2 | 72 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 63.972427 | switch1:eth1 | 161 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 91f688eb586f964e |
| 63.972546 | switch1:eth1 | 162 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | ad617ddf60176ada |
| 63.972664 | switch2:eth1 | 222 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 93.967690 | switch2:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5d750ceee3f66818 |
| 93.967716 | switch2:eth2 | 13 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c003f8a8d553e23f |
| 93.967745 | switch1:eth2 | 103 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 93.967760 | switch1:eth2 | 104 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 93.968074 | switch2:eth1 | 324 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 93.968260 | switch1:eth1 | 234 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | a8fb21a248f59e5e |
| 93.968325 | switch1:eth1 | 235 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | eb73c9239b889a8f |
| 96.576462 | switch2:eth2 | 14 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 123.963123 | switch2:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 169ae60cddfa82da |
| 123.963144 | switch2:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 47a4ddf423ec8b90 |
| 123.963174 | switch1:eth2 | 135 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 123.963258 | switch1:eth2 | 136 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 123.963586 | switch1:eth1 | 307 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | a9e50f682154bacd |
| 123.963610 | switch1:eth1 | 308 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 0b435a0376ff0e53 |
| 123.963779 | switch2:eth1 | 426 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 145.727455 | switch2:eth2 | 17 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 153.968532 | switch2:eth2 | 18 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 469c1dce0b905efe |
| 153.968836 | switch2:eth2 | 19 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 586be9f0ff90ef01 |
| 153.968868 | switch1:eth2 | 167 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 153.968884 | switch1:eth2 | 168 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 153.969191 | switch1:eth1 | 381 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | e80fbaaafbce5984 |
| 153.969317 | switch2:eth1 | 529 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 153.969484 | switch1:eth1 | 382 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | dfe82dcf545441dc |
| 183.963695 | switch2:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | a91f2ff635c7afc7 |
| 183.963713 | switch2:eth2 | 21 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 48e6e077450d52cc |
| 183.963735 | switch1:eth2 | 199 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 183.963751 | switch1:eth2 | 200 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1e:29:00 | dedaf551c0e0a112 |
| 183.964232 | switch2:eth1 | 630 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 183.964275 | switch1:eth1 | 453 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 103e24ef11f6f81b |
| 183.964287 | switch1:eth1 | 454 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | d7d978a523d88b29 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 380 samples, 0 unreachable, longest interval 0.502524 s.
- vrrp-backup · 368 samples, 2 unreachable, longest interval 5.50003 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 380 samples, 0 unreachable, longest interval 0.500255 s.
- switch2 · 380 samples, 0 unreachable, longest interval 0.500116 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the VRRP backup**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.277 | 3.723 | 106 | 76 |
| switch1 | ether2 | -0.277 | 3.723 | 22 | 13 |
| switch1 | ether3 | -0.277 | 3.723 | 13 | 49 |
| switch1 | ether4 | -0.277 | 3.723 | 19 | 4 |
| switch1 | ether5 | -0.277 | 3.723 | 53 | 6 |
| switch1 | ether6 | -0.277 | 3.723 | 45 | 40 |
| switch1 | ether7 | -0.277 | 3.723 | 45 | 40 |
| switch1 | bond-vrrp-backup | -0.277 | 3.723 | 19 | 4 |
| switch1 | bond-vrrp-primary | -0.277 | 3.723 | 13 | 49 |
| switch1 | bridge | -0.277 | 3.723 | 0 | 3 |
| switch1 | host3 | -0.277 | 3.723 | 53 | 6 |
| switch1 | host4 | -0.277 | 3.723 | 45 | 40 |
| switch1 | host5 | -0.277 | 3.723 | 45 | 40 |
| switch1 | lo | -0.277 | 3.723 | 1 | 1 |
| switch1 | mgmt | -0.277 | 3.723 | 108 | 78 |
| switch2 | ether1 | -0.278 | 3.722 | 121 | 90 |
| switch2 | ether2 | -0.278 | 3.722 | 9 | 18 |
| switch2 | ether3 | -0.278 | 3.722 | 36 | 5 |
| switch2 | ether4 | -0.278 | 3.722 | 5 | 4 |
| switch2 | ether5 | -0.278 | 3.722 | 5 | 36 |
| switch2 | ether6 | -0.278 | 3.722 | 35 | 36 |
| switch2 | ether7 | -0.278 | 3.722 | 35 | 36 |
| switch2 | bond-vrrp-backup | -0.278 | 3.722 | 5 | 4 |
| switch2 | bond-vrrp-primary | -0.278 | 3.722 | 36 | 5 |
| switch2 | host3 | -0.278 | 3.722 | 5 | 36 |
| switch2 | host4 | -0.278 | 3.722 | 35 | 36 |
| switch2 | host5 | -0.278 | 3.722 | 35 | 36 |
| switch2 | mgmt | -0.278 | 3.722 | 121 | 90 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.723 | 13.723 | 287 | 220 |
| switch1 | ether2 | 3.723 | 13.723 | 46 | 34 |
| switch1 | ether3 | 3.723 | 13.723 | 17 | 121 |
| switch1 | ether4 | 3.723 | 13.723 | 28 | 13 |
| switch1 | ether5 | 3.723 | 13.723 | 123 | 11 |
| switch1 | ether6 | 3.723 | 13.723 | 107 | 107 |
| switch1 | ether7 | 3.723 | 13.723 | 107 | 107 |
| switch1 | bond-vrrp-backup | 3.723 | 13.723 | 28 | 13 |
| switch1 | bond-vrrp-primary | 3.723 | 13.723 | 17 | 121 |
| switch1 | host3 | 3.723 | 13.723 | 123 | 11 |
| switch1 | host4 | 3.723 | 13.723 | 107 | 107 |
| switch1 | host5 | 3.723 | 13.723 | 107 | 107 |
| switch1 | mgmt | 3.723 | 13.723 | 287 | 219 |
| switch2 | ether1 | 3.722 | 13.722 | 289 | 219 |
| switch2 | ether2 | 3.722 | 13.722 | 38 | 50 |
| switch2 | ether3 | 3.722 | 13.722 | 118 | 15 |
| switch2 | ether4 | 3.722 | 13.722 | 23 | 13 |
| switch2 | ether5 | 3.722 | 13.722 | 22 | 107 |
| switch2 | ether6 | 3.722 | 13.722 | 111 | 107 |
| switch2 | ether7 | 3.722 | 13.722 | 111 | 107 |
| switch2 | bond-vrrp-backup | 3.722 | 13.722 | 23 | 13 |
| switch2 | bond-vrrp-primary | 3.722 | 13.722 | 118 | 15 |
| switch2 | bridge | 3.722 | 13.722 | 0 | 3 |
| switch2 | host3 | 3.722 | 13.722 | 22 | 107 |
| switch2 | host4 | 3.722 | 13.722 | 111 | 107 |
| switch2 | host5 | 3.722 | 13.722 | 111 | 107 |
| switch2 | lo | 3.722 | 13.722 | 1 | 1 |
| switch2 | mgmt | 3.722 | 13.722 | 291 | 221 |

**Reboot the VRRP backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.723 | 39.223 | 809 | 603 |
| switch1 | ether2 | 13.723 | 39.223 | 97 | 71 |
| switch1 | ether3 | 13.723 | 39.223 | 33 | 295 |
| switch1 | ether4 | 13.723 | 39.223 | 56 | 27 |
| switch1 | ether5 | 13.723 | 39.223 | 301 | 26 |
| switch1 | ether6 | 13.723 | 39.223 | 269 | 266 |
| switch1 | ether7 | 13.723 | 39.223 | 269 | 266 |
| switch1 | bond-vrrp-backup | 13.723 | 39.223 | 56 | 27 |
| switch1 | bond-vrrp-primary | 13.723 | 39.223 | 33 | 295 |
| switch1 | bridge | 13.723 | 39.223 | 0 | 3 |
| switch1 | host3 | 13.723 | 39.223 | 301 | 26 |
| switch1 | host4 | 13.723 | 39.223 | 269 | 266 |
| switch1 | host5 | 13.723 | 39.223 | 269 | 266 |
| switch1 | lo | 13.723 | 39.223 | 1 | 1 |
| switch1 | mgmt | 13.723 | 39.223 | 811 | 603 |
| switch2 | ether1 | 13.722 | 39.222 | 801 | 600 |
| switch2 | ether2 | 13.722 | 39.222 | 71 | 97 |
| switch2 | ether3 | 13.722 | 39.222 | 271 | 29 |
| switch2 | ether4 | 13.722 | 39.222 | 34 | 28 |
| switch2 | ether5 | 13.722 | 39.222 | 37 | 264 |
| switch2 | ether6 | 13.722 | 39.222 | 268 | 264 |
| switch2 | ether7 | 13.722 | 39.222 | 268 | 264 |
| switch2 | bond-vrrp-backup | 13.722 | 39.222 | 34 | 28 |
| switch2 | bond-vrrp-primary | 13.722 | 39.222 | 271 | 29 |
| switch2 | bridge | 13.722 | 39.222 | 0 | 3 |
| switch2 | host3 | 13.722 | 39.222 | 37 | 264 |
| switch2 | host4 | 13.722 | 39.222 | 268 | 264 |
| switch2 | host5 | 13.722 | 39.222 | 268 | 264 |
| switch2 | lo | 13.722 | 39.222 | 1 | 1 |
| switch2 | mgmt | 13.722 | 39.222 | 803 | 599 |

**After the backup rejoins**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.223 | 159.223 | 3552 | 2703 |
| switch1 | ether2 | 39.223 | 159.223 | 459 | 339 |
| switch1 | ether3 | 39.223 | 159.223 | 149 | 1414 |
| switch1 | ether4 | 39.223 | 159.223 | 270 | 127 |
| switch1 | ether5 | 39.223 | 159.223 | 1439 | 121 |
| switch1 | ether6 | 39.223 | 159.223 | 1285 | 1271 |
| switch1 | ether7 | 39.223 | 159.223 | 1285 | 1271 |
| switch1 | bond-vrrp-backup | 39.223 | 159.223 | 270 | 127 |
| switch1 | bond-vrrp-primary | 39.223 | 159.223 | 149 | 1414 |
| switch1 | bridge | 39.223 | 159.223 | 0 | 12 |
| switch1 | host3 | 39.223 | 159.223 | 1439 | 121 |
| switch1 | host4 | 39.223 | 159.223 | 1285 | 1271 |
| switch1 | host5 | 39.223 | 159.223 | 1285 | 1271 |
| switch1 | lo | 39.223 | 159.223 | 4 | 4 |
| switch1 | mgmt | 39.223 | 159.223 | 3560 | 2710 |
| switch2 | ether1 | 39.222 | 159.222 | 3547 | 2666 |
| switch2 | ether2 | 39.222 | 159.222 | 339 | 459 |
| switch2 | ether3 | 39.222 | 159.222 | 1300 | 140 |
| switch2 | ether4 | 39.222 | 159.222 | 153 | 126 |
| switch2 | ether5 | 39.222 | 159.222 | 170 | 1272 |
| switch2 | ether6 | 39.222 | 159.222 | 1283 | 1269 |
| switch2 | ether7 | 39.222 | 159.222 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 39.222 | 159.222 | 153 | 126 |
| switch2 | bond-vrrp-primary | 39.222 | 159.222 | 1300 | 140 |
| switch2 | bridge | 39.222 | 159.222 | 0 | 12 |
| switch2 | host3 | 39.222 | 159.222 | 170 | 1272 |
| switch2 | host4 | 39.222 | 159.222 | 1283 | 1269 |
| switch2 | host5 | 39.222 | 159.222 | 1283 | 1269 |
| switch2 | lo | 39.222 | 159.222 | 4 | 4 |
| switch2 | mgmt | 39.222 | 159.222 | 3555 | 2673 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 159.223 | 189.223 | 893 | 638 |
| switch1 | ether2 | 159.223 | 189.223 | 111 | 82 |
| switch1 | ether3 | 159.223 | 189.223 | 37 | 353 |
| switch1 | ether4 | 159.223 | 189.223 | 66 | 31 |
| switch1 | ether5 | 159.223 | 189.223 | 360 | 31 |
| switch1 | ether6 | 159.223 | 189.223 | 321 | 317 |
| switch1 | ether7 | 159.223 | 189.223 | 321 | 317 |
| switch1 | bond-vrrp-backup | 159.223 | 189.223 | 66 | 31 |
| switch1 | bond-vrrp-primary | 159.223 | 189.223 | 37 | 353 |
| switch1 | bridge | 159.223 | 189.223 | 0 | 3 |
| switch1 | host3 | 159.223 | 189.223 | 360 | 31 |
| switch1 | host4 | 159.223 | 189.223 | 321 | 317 |
| switch1 | host5 | 159.223 | 189.223 | 321 | 317 |
| switch1 | lo | 159.223 | 189.223 | 1 | 1 |
| switch1 | mgmt | 159.223 | 189.223 | 895 | 640 |
| switch2 | ether1 | 159.222 | 189.222 | 894 | 660 |
| switch2 | ether2 | 159.222 | 189.222 | 82 | 111 |
| switch2 | ether3 | 159.222 | 189.222 | 324 | 34 |
| switch2 | ether4 | 159.222 | 189.222 | 37 | 32 |
| switch2 | ether5 | 159.222 | 189.222 | 40 | 317 |
| switch2 | ether6 | 159.222 | 189.222 | 320 | 317 |
| switch2 | ether7 | 159.222 | 189.222 | 320 | 317 |
| switch2 | bond-vrrp-backup | 159.222 | 189.222 | 37 | 32 |
| switch2 | bond-vrrp-primary | 159.222 | 189.222 | 324 | 34 |
| switch2 | bridge | 159.222 | 189.222 | 0 | 3 |
| switch2 | host3 | 159.222 | 189.222 | 40 | 317 |
| switch2 | host4 | 159.222 | 189.222 | 320 | 317 |
| switch2 | host5 | 159.222 | 189.222 | 320 | 317 |
| switch2 | lo | 159.222 | 189.222 | 1 | 1 |
| switch2 | mgmt | 159.222 | 189.222 | 896 | 662 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 950 samples, 0 unreachable, longest interval 0.204561 s.
- host5 · 950 samples, 0 unreachable, longest interval 0.203889 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.077 | 3.925 | 43 | 48 |
| host4 | eth2 | -0.077 | 3.925 | 43 | 48 |
| host5 | eth1 | -0.077 | 3.925 | 43 | 48 |
| host5 | eth2 | -0.077 | 3.925 | 43 | 48 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.925 | 13.929 | 106 | 106 |
| host4 | eth2 | 3.925 | 13.929 | 105 | 105 |
| host5 | eth1 | 3.925 | 13.933 | 106 | 106 |
| host5 | eth2 | 3.925 | 13.933 | 105 | 105 |

**Reboot the VRRP backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.929 | 39.546 | 272 | 275 |
| host4 | eth2 | 13.929 | 39.546 | 271 | 274 |
| host5 | eth1 | 13.933 | 39.545 | 272 | 275 |
| host5 | eth2 | 13.933 | 39.545 | 271 | 274 |

**After the backup rejoins**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 39.546 | 159.598 | 1272 | 1286 |
| host4 | eth2 | 39.546 | 159.598 | 1270 | 1284 |
| host5 | eth1 | 39.545 | 159.598 | 1272 | 1286 |
| host5 | eth2 | 39.545 | 159.598 | 1270 | 1284 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 159.598 | 189.612 | 317 | 321 |
| host4 | eth2 | 159.598 | 189.612 | 317 | 320 |
| host5 | eth1 | 159.598 | 189.611 | 317 | 321 |
| host5 | eth2 | 159.598 | 189.611 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.349 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.667 | state | lab state before the test, try 1: pass |
| -0.633 | switch1 log | script,info networka backup-reboot start |
| -0.601 | switch2 log | script,info networka backup-reboot start |
| -0.571 | vrrp-backup log | script,info networka backup-reboot start |
| -0.533 | vrrp-primary log | script,info networka backup-reboot start |
| -0.532 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.279 | state | check before the steps: pass |
| -0.279 | state | All four CHRs run the selected RouterOS build. pass |
| -0.279 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.279 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.279 | state | Both peers use the selected fallback setting. pass |
| -0.279 | state | The two router bonds can collect and distribute on both members. pass |
| -0.279 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.279 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.279 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.278 | state | watching MLAG state on switch1, switch2 |
| -0.278 | state | watching host bonds on host4, host5 |
| -0.278 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.278 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.277 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.277 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cf:e4:05 |
| -0.277 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cf:e4:05 |
| -0.277 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cf:e4:06 |
| -0.277 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cf:e4:06 |
| -0.276 | vrrp-backup VRRP | backup (read ended at -0.234 s) |
| -0.275 | vrrp-primary VRRP | master (read ended at -0.232 s) |
| -0.110 | capture | started at host3:bond0 |
| -0.110 | capture | started at host4:bond0 |
| -0.110 | capture | started at host4:eth1 |
| -0.110 | capture | started at host4:eth2 |
| -0.110 | capture | started at host5:bond0 |
| -0.110 | capture | started at host5:eth1 |
| -0.110 | capture | started at host5:eth2 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch2:eth1 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.947 | quiet window | clean |
| 3.947 | state | watching bridge host entries on switch1, switch2 |
| 3.948 | step | Steady traffic |
| 4.448 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.451 s) |
| 4.448 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.452 s) |
| 13.949 | step | Reboot the VRRP backup |
| 14.042 | reboot | dispatching the reboot to vrrp-backup |
| 14.085 | reboot | vrrp-backup command returned: accepted |
| 14.224 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.225 s) |
| 20.224 | vrrp-backup VRRP | backup (read ended at 21.387 s) |
| 20.586 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP |
| 20.586 | vrrp-backup log | interface,info lo link up |
| 20.586 | vrrp-backup log | interface,info mgmt link up |
| 20.586 | vrrp-backup log | interface,info uplink link up |
| 22.998 | recovery | full lab state after reboot of vrrp-backup: fail |
| 29.690 | recovery | full lab state after reboot of vrrp-backup: pass |
| 39.690 | step | After the backup rejoins |
| 47.423 | switch2:eth2 ingress #7 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 96.576 | switch2:eth2 ingress #14 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 145.727 | switch2:eth2 ingress #17 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 159.690 | step | Final observation |
| 189.691 | state | bridge host-entry sampling stopped |
| 189.691 | state | MLAG-state sampling stopped |
| 189.691 | state | host-bond sampling stopped |
| 189.691 | state | VRRP sampling stopped |
| 189.692 | steps | last step ended |
| 190.576 | state | check after the steps: pass |
| 190.576 | state | All four CHRs run the selected RouterOS build. pass |
| 190.576 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 190.576 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 190.576 | state | Both peers use the selected fallback setting. pass |
| 190.576 | state | The two router bonds can collect and distribute on both members. pass |
| 190.576 | state | Both bond members of all three hosts can collect and distribute. pass |
| 190.576 | state | The primary owns the VRRP address and the backup is ready. pass |
| 190.576 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 190.576 | streams | measurement ended; captures wait for final replies |
| 191.101 | stopped | captures and streams stopped |
| 191.132 | switch1 log | script,info networka backup-reboot end |
| 191.176 | switch2 log | script,info networka backup-reboot end |
| 191.204 | vrrp-backup log | script,info networka backup-reboot end |
| 191.234 | vrrp-primary log | script,info networka backup-reboot end |
| 191.238 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
