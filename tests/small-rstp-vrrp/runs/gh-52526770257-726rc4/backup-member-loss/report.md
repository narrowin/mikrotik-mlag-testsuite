# PASS — backup-member-loss

Withdraw and restore the VRRP backup's member to switch1 while comparing the virtual address and independent host traffic.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Withdraw the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Withdraw the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Withdraw the backup's cable to switch1 | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's cable to switch1 | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Withdraw the backup's cable to switch1 state** · pass
- The backup still has a working member and both VRRP roles remain the same. · pass

**Restore the backup's cable to switch1 state** · pass
- Both of the backup's bond members collect and distribute again. · pass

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.367943 | 13.37836 | 13.37836 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.367933 | 13.378353 | 13.378353 | pass |

## Frame counts · After the cable returns

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 34.367719 | 153.388192 | 153.388192 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 34.367705 | 153.388179 | 153.388179 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 154.367875 | 183.388392 | 183.388392 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 154.367857 | 183.388381 | 183.388381 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 896 frames (448 from 52:54:00:2d:9a:01, 448 from 52:54:00:32:bd:01), most in 10 s: 52, from 4.36794 s (Steady traffic), most in 1 s: 10 · pass.
- switch2:eth1 · 896 frames (448 from 52:54:00:2d:9a:01, 448 from 52:54:00:32:bd:01), most in 10 s: 52, from 4.36793 s (Steady traffic), most in 1 s: 10 · pass.

## Bridge host entries

**pass**
- switch1 · 359 samples across 5 steps, longest interval 0.500715 s.
- switch2 · 359 samples across 5 steps, longest interval 0.500294 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Withdraw the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Restore the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Withdraw the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Restore the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | MNDP 14 |
| switch1:eth2 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 180 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch2:eth1 | 00:00:5e:00:01:14 | CDP 6, VRRP 180 |
| switch2:eth2 | 00:00:5e:00:01:14 | ARP 3, MNDP 14 |
| switch2:eth3 | 00:00:5e:00:01:14 | 0 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.125230 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.125413 | switch2:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.126323 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.126523 | switch2:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.127407 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.127606 | switch2:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.128499 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.128675 | switch2:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.129614 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.129798 | switch2:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.130723 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.130919 | switch2:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.131835 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.132004 | switch2:eth1 | 35 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.132844 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.132995 | switch2:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.133954 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.134144 | switch2:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.135032 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.135215 | switch2:eth1 | 46 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.136137 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.136262 | switch2:eth1 | 51 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.137229 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.137393 | switch2:eth1 | 53 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.138338 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.138513 | switch2:eth1 | 57 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.139438 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.139660 | switch2:eth1 | 60 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.140544 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.140719 | switch2:eth1 | 63 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.141625 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.141758 | switch2:eth1 | 66 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.142594 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.142794 | switch2:eth1 | 69 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.142705 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.142880 | switch2:eth1 | 74 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.143807 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.143987 | switch2:eth1 | 77 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 23.144905 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.145100 | switch2:eth1 | 80 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 26.944995 | switch1:eth2 | 28 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 26.945050 | switch1:eth2 | 29 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:59:1e:00 | 09f90ffebdaff492 |
| 26.945133 | switch2:eth2 | 2 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 65fc6c5e7a4ea5f3 |
| 26.945145 | switch2:eth2 | 3 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c432308d08da5e9e |
| 26.947235 | switch2:eth1 | 94 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 26.948127 | switch1:eth1 | 67 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3a1e69e731837ebe |
| 26.948197 | switch1:eth1 | 68 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6d5324bfec7e7e71 |
| 29.340989 | switch2:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9b55cd2400aad66d |
| 29.341026 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | df536d7fa054c626 |
| 29.341324 | switch1:eth1 | 73 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | fecba6adfd318e35 |
| 29.341389 | switch1:eth1 | 74 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | fc523bff934eb883 |
| 48.999834 | switch2:eth2 | 6 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 56.944038 | switch2:eth2 | 7 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | cc34ec9d20a8174c |
| 56.944057 | switch2:eth2 | 8 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c74a90c0c8b3782c |
| 56.944081 | switch1:eth2 | 60 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 56.944099 | switch1:eth2 | 61 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:59:1e:00 | 09f90ffebdaff492 |
| 56.944555 | switch1:eth1 | 143 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2cb6b7e07fabed55 |
| 56.944591 | switch1:eth1 | 144 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 099fefd172a4a4ba |
| 56.944731 | switch2:eth1 | 197 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 86.942689 | switch2:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 0c1aead32cc485db |
| 86.942708 | switch2:eth2 | 10 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2142baf8b5e522cd |
| 86.942784 | switch1:eth2 | 92 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 86.942805 | switch1:eth2 | 93 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:59:1e:00 | 09f90ffebdaff492 |
| 86.943444 | switch2:eth1 | 300 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 86.943473 | switch1:eth1 | 217 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3d8f8235037b76fb |
| 86.943531 | switch1:eth1 | 218 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 94d2da53f7a2174c |
| 98.150838 | switch2:eth2 | 11 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 116.949384 | switch2:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ad5cee8ee4d39786 |
| 116.949402 | switch2:eth2 | 13 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7fd6b5334f60e132 |
| 116.949555 | switch1:eth2 | 124 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 116.949578 | switch1:eth2 | 125 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:59:1e:00 | 09f90ffebdaff492 |
| 116.949934 | switch2:eth1 | 403 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 116.950002 | switch1:eth1 | 291 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | b8143d67b4f3fef2 |
| 116.950058 | switch1:eth1 | 292 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | bd3838284e7d7598 |
| 146.949403 | switch2:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4fb4016a1f3d40bf |
| 146.949423 | switch2:eth2 | 15 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 408c501db7051574 |
| 146.949460 | switch1:eth2 | 156 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 146.949480 | switch1:eth2 | 157 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:59:1e:00 | 09f90ffebdaff492 |
| 146.949998 | switch1:eth1 | 365 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | bc645e944de04afd |
| 146.950221 | switch1:eth1 | 366 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 201ea2c16851f5b1 |
| 146.950275 | switch2:eth1 | 506 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 147.302868 | switch2:eth2 | 16 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 176.941822 | switch2:eth2 | 17 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | fec89641885c80f6 |
| 176.941839 | switch2:eth2 | 18 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2cf488b17247c901 |
| 176.941863 | switch1:eth2 | 188 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 176.941881 | switch1:eth2 | 189 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:59:1e:00 | 09f90ffebdaff492 |
| 176.942276 | switch2:eth1 | 609 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 176.942578 | switch1:eth1 | 439 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8a8c194159b20e1a |
| 176.942614 | switch1:eth1 | 440 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5ed35771c5c2ff0e |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 370 samples, 0 unreachable, longest interval 0.500765 s.
- vrrp-backup · 370 samples, 0 unreachable, longest interval 0.502026 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 370 samples, 0 unreachable, longest interval 0.500581 s.
- switch2 · 370 samples, 0 unreachable, longest interval 0.501231 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.287 | 3.713 | 186 | 130 |
| switch1 | ether2 | -0.287 | 3.713 | 45 | 33 |
| switch1 | ether3 | -0.287 | 3.713 | 21 | 59 |
| switch1 | ether4 | -0.287 | 3.713 | 32 | 11 |
| switch1 | ether5 | -0.287 | 3.713 | 66 | 10 |
| switch1 | ether6 | -0.287 | 3.713 | 50 | 44 |
| switch1 | ether7 | -0.287 | 3.713 | 50 | 44 |
| switch1 | bond-vrrp-backup | -0.287 | 3.713 | 32 | 11 |
| switch1 | bond-vrrp-primary | -0.287 | 3.713 | 21 | 59 |
| switch1 | bridge | -0.287 | 3.713 | 0 | 3 |
| switch1 | host3 | -0.287 | 3.713 | 66 | 10 |
| switch1 | host4 | -0.287 | 3.713 | 50 | 44 |
| switch1 | host5 | -0.287 | 3.713 | 50 | 44 |
| switch1 | lo | -0.287 | 3.713 | 1 | 1 |
| switch1 | mgmt | -0.287 | 3.713 | 188 | 129 |
| switch2 | ether1 | -0.286 | 3.714 | 212 | 140 |
| switch2 | ether2 | -0.286 | 3.714 | 33 | 45 |
| switch2 | ether3 | -0.286 | 3.714 | 50 | 15 |
| switch2 | ether4 | -0.286 | 3.714 | 17 | 11 |
| switch2 | ether5 | -0.286 | 3.714 | 23 | 43 |
| switch2 | ether6 | -0.286 | 3.714 | 49 | 43 |
| switch2 | ether7 | -0.286 | 3.714 | 49 | 43 |
| switch2 | bond-vrrp-backup | -0.286 | 3.714 | 17 | 11 |
| switch2 | bond-vrrp-primary | -0.286 | 3.714 | 50 | 15 |
| switch2 | bridge | -0.286 | 3.714 | 0 | 3 |
| switch2 | host3 | -0.286 | 3.714 | 23 | 43 |
| switch2 | host4 | -0.286 | 3.714 | 49 | 43 |
| switch2 | host5 | -0.286 | 3.714 | 49 | 43 |
| switch2 | lo | -0.286 | 3.714 | 1 | 1 |
| switch2 | mgmt | -0.286 | 3.714 | 214 | 139 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.713 | 13.713 | 291 | 215 |
| switch1 | ether2 | 3.713 | 13.713 | 37 | 24 |
| switch1 | ether3 | 3.713 | 13.713 | 10 | 115 |
| switch1 | ether4 | 3.713 | 13.713 | 20 | 9 |
| switch1 | ether5 | 3.713 | 13.713 | 115 | 11 |
| switch1 | ether6 | 3.713 | 13.713 | 106 | 107 |
| switch1 | ether7 | 3.713 | 13.713 | 106 | 107 |
| switch1 | bond-vrrp-backup | 3.713 | 13.713 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.713 | 13.713 | 10 | 115 |
| switch1 | host3 | 3.713 | 13.713 | 115 | 11 |
| switch1 | host4 | 3.713 | 13.713 | 106 | 107 |
| switch1 | host5 | 3.713 | 13.713 | 106 | 107 |
| switch1 | mgmt | 3.713 | 13.713 | 291 | 214 |
| switch2 | ether1 | 3.714 | 13.714 | 287 | 219 |
| switch2 | ether2 | 3.714 | 13.714 | 24 | 37 |
| switch2 | ether3 | 3.714 | 13.714 | 105 | 9 |
| switch2 | ether4 | 3.714 | 13.714 | 9 | 9 |
| switch2 | ether5 | 3.714 | 13.714 | 9 | 106 |
| switch2 | ether6 | 3.714 | 13.714 | 105 | 106 |
| switch2 | ether7 | 3.714 | 13.714 | 105 | 106 |
| switch2 | bond-vrrp-backup | 3.714 | 13.714 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.714 | 13.714 | 105 | 9 |
| switch2 | host3 | 3.714 | 13.714 | 9 | 106 |
| switch2 | host4 | 3.714 | 13.714 | 105 | 106 |
| switch2 | host5 | 3.714 | 13.714 | 105 | 106 |
| switch2 | mgmt | 3.714 | 13.714 | 287 | 218 |

**Withdraw the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.713 | 23.713 | 301 | 218 |
| switch1 | ether2 | 13.713 | 23.713 | 36 | 24 |
| switch1 | ether3 | 13.713 | 23.713 | 10 | 116 |
| switch1 | ether4 | 13.713 | 23.713 | 0 | 1 |
| switch1 | ether5 | 13.713 | 23.713 | 116 | 11 |
| switch1 | ether6 | 13.713 | 23.713 | 106 | 108 |
| switch1 | ether7 | 13.713 | 23.713 | 107 | 107 |
| switch1 | bond-vrrp-backup | 13.713 | 23.713 | 0 | 1 |
| switch1 | bond-vrrp-primary | 13.713 | 23.713 | 10 | 116 |
| switch1 | host3 | 13.713 | 23.713 | 116 | 11 |
| switch1 | host4 | 13.713 | 23.713 | 106 | 108 |
| switch1 | host5 | 13.713 | 23.713 | 107 | 107 |
| switch1 | mgmt | 13.713 | 23.713 | 300 | 217 |
| switch2 | ether1 | 13.714 | 23.714 | 293 | 216 |
| switch2 | ether2 | 13.714 | 23.714 | 24 | 36 |
| switch2 | ether3 | 13.714 | 23.714 | 106 | 9 |
| switch2 | ether4 | 13.714 | 23.714 | 20 | 9 |
| switch2 | ether5 | 13.714 | 23.714 | 9 | 107 |
| switch2 | ether6 | 13.714 | 23.714 | 106 | 107 |
| switch2 | ether7 | 13.714 | 23.714 | 106 | 107 |
| switch2 | bond-vrrp-backup | 13.714 | 23.714 | 20 | 9 |
| switch2 | bond-vrrp-primary | 13.714 | 23.714 | 106 | 9 |
| switch2 | host3 | 13.714 | 23.714 | 9 | 107 |
| switch2 | host4 | 13.714 | 23.714 | 106 | 107 |
| switch2 | host5 | 13.714 | 23.714 | 106 | 107 |
| switch2 | mgmt | 13.714 | 23.714 | 293 | 216 |

**Restore the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 23.713 | 34.213 | 301 | 209 |
| switch1 | ether2 | 23.713 | 34.213 | 49 | 38 |
| switch1 | ether3 | 23.713 | 34.213 | 19 | 124 |
| switch1 | ether4 | 23.713 | 34.213 | 38 | 19 |
| switch1 | ether5 | 23.713 | 34.213 | 131 | 10 |
| switch1 | ether6 | 23.713 | 34.213 | 111 | 105 |
| switch1 | ether7 | 23.713 | 34.213 | 110 | 106 |
| switch1 | bond-vrrp-backup | 23.713 | 34.213 | 38 | 19 |
| switch1 | bond-vrrp-primary | 23.713 | 34.213 | 19 | 124 |
| switch1 | bridge | 23.713 | 34.213 | 0 | 3 |
| switch1 | host3 | 23.713 | 34.213 | 131 | 10 |
| switch1 | host4 | 23.713 | 34.213 | 111 | 105 |
| switch1 | host5 | 23.713 | 34.213 | 110 | 106 |
| switch1 | lo | 23.713 | 34.213 | 1 | 1 |
| switch1 | mgmt | 23.713 | 34.213 | 303 | 211 |
| switch2 | ether1 | 23.714 | 34.214 | 292 | 222 |
| switch2 | ether2 | 23.714 | 34.214 | 38 | 49 |
| switch2 | ether3 | 23.714 | 34.214 | 112 | 17 |
| switch2 | ether4 | 23.714 | 34.214 | 21 | 13 |
| switch2 | ether5 | 23.714 | 34.214 | 24 | 105 |
| switch2 | ether6 | 23.714 | 34.214 | 110 | 105 |
| switch2 | ether7 | 23.714 | 34.214 | 110 | 105 |
| switch2 | bond-vrrp-backup | 23.714 | 34.214 | 21 | 13 |
| switch2 | bond-vrrp-primary | 23.714 | 34.214 | 112 | 17 |
| switch2 | bridge | 23.714 | 34.214 | 0 | 3 |
| switch2 | host3 | 23.714 | 34.214 | 24 | 105 |
| switch2 | host4 | 23.714 | 34.214 | 110 | 105 |
| switch2 | host5 | 23.714 | 34.214 | 110 | 105 |
| switch2 | lo | 23.714 | 34.214 | 1 | 1 |
| switch2 | mgmt | 23.714 | 34.214 | 294 | 224 |

**After the cable returns**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.213 | 154.213 | 3524 | 2585 |
| switch1 | ether2 | 34.213 | 154.213 | 459 | 336 |
| switch1 | ether3 | 34.213 | 154.213 | 149 | 1411 |
| switch1 | ether4 | 34.213 | 154.213 | 267 | 126 |
| switch1 | ether5 | 34.213 | 154.213 | 1436 | 122 |
| switch1 | ether6 | 34.213 | 154.213 | 1285 | 1272 |
| switch1 | ether7 | 34.213 | 154.213 | 1285 | 1272 |
| switch1 | bond-vrrp-backup | 34.213 | 154.213 | 267 | 126 |
| switch1 | bond-vrrp-primary | 34.213 | 154.213 | 149 | 1411 |
| switch1 | bridge | 34.213 | 154.213 | 0 | 12 |
| switch1 | host3 | 34.213 | 154.213 | 1436 | 122 |
| switch1 | host4 | 34.213 | 154.213 | 1285 | 1272 |
| switch1 | host5 | 34.213 | 154.213 | 1285 | 1272 |
| switch1 | lo | 34.213 | 154.213 | 4 | 4 |
| switch1 | mgmt | 34.213 | 154.213 | 3532 | 2592 |
| switch2 | ether1 | 34.214 | 154.214 | 3530 | 2559 |
| switch2 | ether2 | 34.214 | 154.214 | 336 | 459 |
| switch2 | ether3 | 34.214 | 154.214 | 1297 | 136 |
| switch2 | ether4 | 34.214 | 154.214 | 147 | 126 |
| switch2 | ether5 | 34.214 | 154.214 | 164 | 1273 |
| switch2 | ether6 | 34.214 | 154.214 | 1283 | 1270 |
| switch2 | ether7 | 34.214 | 154.214 | 1283 | 1270 |
| switch2 | bond-vrrp-backup | 34.214 | 154.214 | 147 | 126 |
| switch2 | bond-vrrp-primary | 34.214 | 154.214 | 1297 | 136 |
| switch2 | bridge | 34.214 | 154.214 | 0 | 12 |
| switch2 | host3 | 34.214 | 154.214 | 164 | 1273 |
| switch2 | host4 | 34.214 | 154.214 | 1283 | 1270 |
| switch2 | host5 | 34.214 | 154.214 | 1283 | 1270 |
| switch2 | lo | 34.214 | 154.214 | 4 | 4 |
| switch2 | mgmt | 34.214 | 154.214 | 3538 | 2566 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.213 | 184.213 | 891 | 646 |
| switch1 | ether2 | 154.213 | 184.213 | 113 | 84 |
| switch1 | ether3 | 154.213 | 184.213 | 36 | 353 |
| switch1 | ether4 | 154.213 | 184.213 | 66 | 31 |
| switch1 | ether5 | 154.213 | 184.213 | 358 | 30 |
| switch1 | ether6 | 154.213 | 184.213 | 320 | 317 |
| switch1 | ether7 | 154.213 | 184.213 | 320 | 317 |
| switch1 | bond-vrrp-backup | 154.213 | 184.213 | 66 | 31 |
| switch1 | bond-vrrp-primary | 154.213 | 184.213 | 36 | 353 |
| switch1 | bridge | 154.213 | 184.213 | 0 | 3 |
| switch1 | host3 | 154.213 | 184.213 | 358 | 30 |
| switch1 | host4 | 154.213 | 184.213 | 320 | 317 |
| switch1 | host5 | 154.213 | 184.213 | 320 | 317 |
| switch1 | lo | 154.213 | 184.213 | 1 | 1 |
| switch1 | mgmt | 154.213 | 184.213 | 893 | 648 |
| switch2 | ether1 | 154.214 | 184.214 | 888 | 636 |
| switch2 | ether2 | 154.214 | 184.214 | 84 | 113 |
| switch2 | ether3 | 154.214 | 184.214 | 323 | 34 |
| switch2 | ether4 | 154.214 | 184.214 | 38 | 31 |
| switch2 | ether5 | 154.214 | 184.214 | 40 | 317 |
| switch2 | ether6 | 154.214 | 184.214 | 320 | 317 |
| switch2 | ether7 | 154.214 | 184.214 | 320 | 317 |
| switch2 | bond-vrrp-backup | 154.214 | 184.214 | 38 | 31 |
| switch2 | bond-vrrp-primary | 154.214 | 184.214 | 323 | 34 |
| switch2 | bridge | 154.214 | 184.214 | 0 | 3 |
| switch2 | host3 | 154.214 | 184.214 | 40 | 317 |
| switch2 | host4 | 154.214 | 184.214 | 320 | 317 |
| switch2 | host5 | 154.214 | 184.214 | 320 | 317 |
| switch2 | lo | 154.214 | 184.214 | 1 | 1 |
| switch2 | mgmt | 154.214 | 184.214 | 890 | 638 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 923 samples, 0 unreachable, longest interval 0.201002 s.
- host5 · 923 samples, 0 unreachable, longest interval 0.200553 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.086 | 3.916 | 43 | 43 |
| host4 | eth2 | -0.086 | 3.916 | 43 | 48 |
| host5 | eth1 | -0.085 | 3.917 | 43 | 43 |
| host5 | eth2 | -0.085 | 3.917 | 43 | 48 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.916 | 13.922 | 106 | 106 |
| host4 | eth2 | 3.916 | 13.922 | 105 | 105 |
| host5 | eth1 | 3.917 | 13.922 | 106 | 106 |
| host5 | eth2 | 3.917 | 13.922 | 105 | 105 |

**Withdraw the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.922 | 24.126 | 109 | 108 |
| host4 | eth2 | 13.922 | 24.126 | 108 | 107 |
| host5 | eth1 | 13.922 | 24.127 | 109 | 108 |
| host5 | eth2 | 13.922 | 24.127 | 108 | 107 |

**Restore the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 24.126 | 34.131 | 106 | 110 |
| host4 | eth2 | 24.126 | 34.131 | 106 | 110 |
| host5 | eth1 | 24.127 | 34.131 | 106 | 110 |
| host5 | eth2 | 24.127 | 34.131 | 106 | 110 |

**After the cable returns**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.131 | 154.188 | 1272 | 1286 |
| host4 | eth2 | 34.131 | 154.188 | 1270 | 1284 |
| host5 | eth1 | 34.131 | 154.189 | 1272 | 1286 |
| host5 | eth2 | 34.131 | 154.189 | 1270 | 1284 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 154.188 | 184.203 | 317 | 321 |
| host4 | eth2 | 154.188 | 184.203 | 317 | 321 |
| host5 | eth1 | 154.189 | 184.203 | 317 | 321 |
| host5 | eth2 | 154.189 | 184.203 | 317 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.346 | test | backup-member-loss started in lab small-rstp-vrrp |
| -0.703 | state | lab state before the test, try 1: pass |
| -0.670 | switch1 log | script,info networka backup-member-loss start |
| -0.623 | switch2 log | script,info networka backup-member-loss start |
| -0.588 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.548 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.541 | switch log | marker 'networka backup-member-loss start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.287 | state | check before the steps: pass |
| -0.287 | state | All four CHRs run the selected RouterOS build. pass |
| -0.287 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.287 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.287 | state | Both peers use the selected fallback setting. pass |
| -0.287 | state | The two router bonds can collect and distribute on both members. pass |
| -0.287 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.287 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.287 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.287 | state | watching MLAG state on switch1, switch2 |
| -0.287 | state | watching host bonds on host4, host5 |
| -0.287 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.287 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.286 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.286 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:bd:05 |
| -0.286 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:bd:05 |
| -0.285 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:bd:06 |
| -0.285 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:bd:06 |
| -0.284 | vrrp-primary VRRP | master (read ended at -0.255 s) |
| -0.284 | vrrp-backup VRRP | backup (read ended at -0.250 s) |
| -0.113 | capture | started at host3:bond0 |
| -0.113 | capture | started at host4:bond0 |
| -0.113 | capture | started at host4:eth1 |
| -0.113 | capture | started at host4:eth2 |
| -0.113 | capture | started at host5:bond0 |
| -0.113 | capture | started at host5:eth1 |
| -0.113 | capture | started at host5:eth2 |
| -0.113 | capture | started at switch1:eth3 |
| -0.113 | capture | started at vrrp-backup:eth1 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch2:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.022 | quiet window | clean |
| 4.022 | state | watching bridge host entries on switch1, switch2 |
| 4.023 | step | Steady traffic |
| 4.522 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.526 s) |
| 4.523 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.527 s) |
| 14.023 | step | Withdraw the backup's cable to switch1 |
| 14.060 | cable | vrrp-backup:eth1 set down |
| 14.060 | cable | vrrp-backup:eth1 down at both ends |
| 14.128 | switch1 log | interface,info bond-vrrp-backup link down |
| 14.133 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.320 | switch1 log | interface,info ether4 link down |
| 14.340 | vrrp-backup log | interface,info ether2 link down |
| 24.128 | state | Withdraw the backup's cable to switch1 pass |
| 24.128 | step | Restore the backup's cable to switch1 |
| 24.151 | cable | vrrp-backup:eth1 set up |
| 24.151 | cable | vrrp-backup:eth1 up at both ends |
| 24.248 | switch1 log | interface,info bond-vrrp-backup link up |
| 24.251 | switch1 log | bridge,stp bond-vrrp-backup:0  becomes Designated |
| 24.251 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_SYNCED |
| 24.251 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_LEARN |
| 24.251 | switch1 log | bridge,stp bond-vrrp-backup:0  learning |
| 24.251 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_FORWARD |
| 24.251 | switch1 log | bridge,stp bond-vrrp-backup:0  forwarding |
| 24.321 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.355 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.240 | state | Restore the backup's cable to switch1 pass |
| 34.240 | step | After the cable returns |
| 49.000 | switch2:eth2 ingress #6 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 98.151 | switch2:eth2 ingress #11 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 147.303 | switch2:eth2 ingress #16 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 154.240 | step | Final observation |
| 184.240 | state | bridge host-entry sampling stopped |
| 184.241 | state | MLAG-state sampling stopped |
| 184.267 | state | host-bond sampling stopped |
| 184.268 | state | VRRP sampling stopped |
| 184.268 | steps | last step ended |
| 185.144 | state | check after the steps: pass |
| 185.144 | state | All four CHRs run the selected RouterOS build. pass |
| 185.144 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 185.144 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 185.144 | state | Both peers use the selected fallback setting. pass |
| 185.144 | state | The two router bonds can collect and distribute on both members. pass |
| 185.144 | state | Both bond members of all three hosts can collect and distribute. pass |
| 185.144 | state | The primary owns the VRRP address and the backup is ready. pass |
| 185.144 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 185.144 | streams | measurement ended; captures wait for final replies |
| 185.668 | stopped | captures and streams stopped |
| 185.691 | switch1 log | script,info networka backup-member-loss end |
| 185.715 | switch2 log | script,info networka backup-member-loss end |
| 185.747 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.786 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.793 | switch log | marker 'networka backup-member-loss end' written on switch1, switch2, vrrp-backup, vrrp-primary |
