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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.562743 | 13.564923 | 13.564923 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.562754 | 13.56491 | 13.56491 | pass |

## Frame counts · After the cable returns

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 572 | 34.568102 | 153.568584 | 153.568584 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 572 | 34.56812 | 153.568597 | 153.568597 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 142 | 154.567951 | 183.574052 | 183.574052 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 142 | 154.567963 | 183.574041 | 183.574041 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 890 frames (445 from 52:54:00:42:4d:01, 445 from 52:54:00:57:53:01), most in 10 s: 54, from 40.5683 s (After the cable returns), most in 1 s: 12 · pass.
- switch2:eth1 · 890 frames (445 from 52:54:00:42:4d:01, 445 from 52:54:00:57:53:01), most in 10 s: 54, from 40.5683 s (After the cable returns), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 359 samples across 5 steps, longest interval 0.500446 s.
- switch2 · 360 samples across 5 steps, longest interval 0.500399 s.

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
| switch2:eth2 | 00:00:5e:00:01:14 | ARP 4, MNDP 14 |
| switch2:eth3 | 00:00:5e:00:01:14 | 0 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.074766 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.074932 | switch2:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.075831 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.075997 | switch2:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.076967 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.077153 | switch2:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.077308 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.077457 | switch2:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.078424 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.078593 | switch2:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.079476 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.079627 | switch2:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.080571 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.080753 | switch2:eth1 | 35 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.081643 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.081793 | switch2:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.082547 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.082706 | switch2:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.083636 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.083875 | switch2:eth1 | 46 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.084724 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.084907 | switch2:eth1 | 49 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.085787 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.085982 | switch2:eth1 | 52 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.086908 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.087085 | switch2:eth1 | 57 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.087263 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.087410 | switch2:eth1 | 60 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.088354 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.088503 | switch2:eth1 | 63 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.089446 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.089594 | switch2:eth1 | 66 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.090507 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.090706 | switch2:eth1 | 69 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.091602 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.091770 | switch2:eth1 | 74 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.092507 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.092646 | switch2:eth1 | 77 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 23.093607 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.093807 | switch2:eth1 | 80 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 26.685578 | switch2:eth2 | 2 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | e1969f06b3565963 |
| 26.685705 | switch2:eth2 | 3 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 0a2829153d7fd27d |
| 26.685779 | switch1:eth2 | 28 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 26.685837 | switch1:eth2 | 29 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:34:13:00 | d83d1eced2b6f559 |
| 26.686070 | switch2:eth1 | 94 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 26.686438 | switch1:eth1 | 67 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2c9cdd3c83d4e034 |
| 26.686466 | switch1:eth1 | 68 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | e820a79e1a5836ea |
| 27.760466 | switch2:eth2 | 4 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 01b39ee2135dd803 |
| 27.760515 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | ed04d1a23a1c0bfd |
| 27.760976 | switch1:eth1 | 71 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6987e533a1eeb328 |
| 27.761085 | switch1:eth1 | 72 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | e6fc3b9b0bda221a |
| 43.073177 | switch2:eth2 | 6 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 56.684658 | switch2:eth2 | 7 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 04866c4991671e99 |
| 56.684687 | switch2:eth2 | 8 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9339fe0c633b4cfd |
| 56.684794 | switch1:eth2 | 60 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 56.684819 | switch1:eth2 | 61 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:34:13:00 | d83d1eced2b6f559 |
| 56.685288 | switch1:eth1 | 142 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | a100d3504ef096e5 |
| 56.685320 | switch1:eth1 | 143 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4add15861399582d |
| 56.685516 | switch2:eth1 | 196 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 86.680537 | switch2:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | d7f7a28b685ffeeb |
| 86.680603 | switch2:eth2 | 10 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 34841197e4214aae |
| 86.680694 | switch1:eth2 | 92 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 86.680780 | switch1:eth2 | 93 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:34:13:00 | d83d1eced2b6f559 |
| 86.681082 | switch1:eth1 | 216 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 449122964a0e1427 |
| 86.681138 | switch2:eth1 | 299 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 86.681383 | switch1:eth1 | 217 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 601fa30ef35adef5 |
| 88.129128 | switch2:eth2 | 11 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 116.679501 | switch2:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 023747651ff522a7 |
| 116.679527 | switch2:eth2 | 13 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6ffc8404ca9d6ccf |
| 116.679561 | switch1:eth2 | 124 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 116.679687 | switch1:eth2 | 125 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:34:13:00 | d83d1eced2b6f559 |
| 116.680236 | switch2:eth1 | 401 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 116.680460 | switch1:eth1 | 289 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 365c995fea463d77 |
| 116.680573 | switch1:eth1 | 290 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9219d35ec8158e79 |
| 133.185154 | switch2:eth2 | 14 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 146.679342 | switch2:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | f6a94d4352f2c20d |
| 146.679357 | switch2:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c7806bd992a9bc98 |
| 146.679396 | switch1:eth2 | 156 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 146.679425 | switch1:eth2 | 157 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:34:13:00 | d83d1eced2b6f559 |
| 146.679932 | switch2:eth1 | 504 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 146.679983 | switch1:eth1 | 363 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2504905878ddb660 |
| 146.680043 | switch1:eth1 | 364 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5e6afeea880bc32e |
| 176.680761 | switch2:eth2 | 17 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7fe5b6967e8f989f |
| 176.680840 | switch2:eth2 | 18 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2776f8fe03a53015 |
| 176.681252 | switch1:eth1 | 436 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 370a3ac42a689417 |
| 176.681279 | switch1:eth1 | 437 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4fbfd455935ee4b0 |
| 176.681344 | switch1:eth2 | 188 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 176.681373 | switch1:eth2 | 189 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:34:13:00 | d83d1eced2b6f559 |
| 176.681624 | switch2:eth1 | 606 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 178.241188 | switch2:eth2 | 19 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 370 samples, 0 unreachable, longest interval 0.502163 s.
- vrrp-backup · 370 samples, 0 unreachable, longest interval 0.501803 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 370 samples, 0 unreachable, longest interval 0.500526 s.
- switch2 · 370 samples, 0 unreachable, longest interval 0.500656 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.288 | 3.713 | 213 | 150 |
| switch1 | ether2 | -0.288 | 3.713 | 44 | 32 |
| switch1 | ether3 | -0.288 | 3.713 | 21 | 58 |
| switch1 | ether4 | -0.288 | 3.713 | 30 | 11 |
| switch1 | ether5 | -0.288 | 3.713 | 64 | 10 |
| switch1 | ether6 | -0.288 | 3.713 | 49 | 44 |
| switch1 | ether7 | -0.288 | 3.713 | 49 | 44 |
| switch1 | bond-vrrp-backup | -0.288 | 3.713 | 30 | 11 |
| switch1 | bond-vrrp-primary | -0.288 | 3.713 | 21 | 58 |
| switch1 | bridge | -0.288 | 3.713 | 0 | 3 |
| switch1 | host3 | -0.288 | 3.713 | 64 | 10 |
| switch1 | host4 | -0.288 | 3.713 | 49 | 44 |
| switch1 | host5 | -0.288 | 3.713 | 49 | 44 |
| switch1 | lo | -0.288 | 3.713 | 1 | 1 |
| switch1 | mgmt | -0.288 | 3.713 | 215 | 149 |
| switch2 | ether1 | -0.287 | 3.713 | 192 | 142 |
| switch2 | ether2 | -0.287 | 3.713 | 33 | 45 |
| switch2 | ether3 | -0.287 | 3.713 | 50 | 16 |
| switch2 | ether4 | -0.287 | 3.713 | 17 | 12 |
| switch2 | ether5 | -0.287 | 3.713 | 23 | 44 |
| switch2 | ether6 | -0.287 | 3.713 | 49 | 44 |
| switch2 | ether7 | -0.287 | 3.713 | 49 | 44 |
| switch2 | bond-vrrp-backup | -0.287 | 3.713 | 17 | 12 |
| switch2 | bond-vrrp-primary | -0.287 | 3.713 | 50 | 16 |
| switch2 | bridge | -0.287 | 3.713 | 0 | 3 |
| switch2 | host3 | -0.287 | 3.713 | 23 | 44 |
| switch2 | host4 | -0.287 | 3.713 | 49 | 44 |
| switch2 | host5 | -0.287 | 3.713 | 49 | 44 |
| switch2 | lo | -0.287 | 3.713 | 1 | 1 |
| switch2 | mgmt | -0.287 | 3.713 | 194 | 140 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.713 | 13.713 | 292 | 232 |
| switch1 | ether2 | 3.713 | 13.713 | 37 | 24 |
| switch1 | ether3 | 3.713 | 13.713 | 10 | 115 |
| switch1 | ether4 | 3.713 | 13.713 | 20 | 9 |
| switch1 | ether5 | 3.713 | 13.713 | 115 | 10 |
| switch1 | ether6 | 3.713 | 13.713 | 106 | 106 |
| switch1 | ether7 | 3.713 | 13.713 | 106 | 106 |
| switch1 | bond-vrrp-backup | 3.713 | 13.713 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.713 | 13.713 | 10 | 115 |
| switch1 | host3 | 3.713 | 13.713 | 115 | 10 |
| switch1 | host4 | 3.713 | 13.713 | 106 | 106 |
| switch1 | host5 | 3.713 | 13.713 | 106 | 106 |
| switch1 | mgmt | 3.713 | 13.713 | 292 | 231 |
| switch2 | ether1 | 3.713 | 13.713 | 294 | 233 |
| switch2 | ether2 | 3.713 | 13.713 | 24 | 37 |
| switch2 | ether3 | 3.713 | 13.713 | 105 | 9 |
| switch2 | ether4 | 3.713 | 13.713 | 9 | 9 |
| switch2 | ether5 | 3.713 | 13.713 | 9 | 105 |
| switch2 | ether6 | 3.713 | 13.713 | 105 | 105 |
| switch2 | ether7 | 3.713 | 13.713 | 105 | 105 |
| switch2 | bond-vrrp-backup | 3.713 | 13.713 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.713 | 13.713 | 105 | 9 |
| switch2 | host3 | 3.713 | 13.713 | 9 | 105 |
| switch2 | host4 | 3.713 | 13.713 | 105 | 105 |
| switch2 | host5 | 3.713 | 13.713 | 105 | 105 |
| switch2 | mgmt | 3.713 | 13.713 | 295 | 233 |

**Withdraw the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.713 | 23.713 | 306 | 230 |
| switch1 | ether2 | 13.713 | 23.713 | 35 | 24 |
| switch1 | ether3 | 13.713 | 23.713 | 9 | 116 |
| switch1 | ether5 | 13.713 | 23.713 | 116 | 10 |
| switch1 | ether6 | 13.713 | 23.713 | 107 | 107 |
| switch1 | ether7 | 13.713 | 23.713 | 106 | 108 |
| switch1 | bond-vrrp-primary | 13.713 | 23.713 | 9 | 116 |
| switch1 | host3 | 13.713 | 23.713 | 116 | 10 |
| switch1 | host4 | 13.713 | 23.713 | 107 | 107 |
| switch1 | host5 | 13.713 | 23.713 | 106 | 108 |
| switch1 | mgmt | 13.713 | 23.713 | 305 | 229 |
| switch2 | ether1 | 13.713 | 23.713 | 295 | 241 |
| switch2 | ether2 | 13.713 | 23.713 | 24 | 35 |
| switch2 | ether3 | 13.713 | 23.713 | 106 | 9 |
| switch2 | ether4 | 13.713 | 23.713 | 18 | 9 |
| switch2 | ether5 | 13.713 | 23.713 | 9 | 107 |
| switch2 | ether6 | 13.713 | 23.713 | 106 | 107 |
| switch2 | ether7 | 13.713 | 23.713 | 106 | 107 |
| switch2 | bond-vrrp-backup | 13.713 | 23.713 | 18 | 9 |
| switch2 | bond-vrrp-primary | 13.713 | 23.713 | 106 | 9 |
| switch2 | host3 | 13.713 | 23.713 | 9 | 107 |
| switch2 | host4 | 13.713 | 23.713 | 106 | 107 |
| switch2 | host5 | 13.713 | 23.713 | 106 | 107 |
| switch2 | mgmt | 13.713 | 23.713 | 294 | 241 |

**Restore the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 23.713 | 34.213 | 304 | 231 |
| switch1 | ether2 | 23.713 | 34.213 | 50 | 38 |
| switch1 | ether3 | 23.713 | 34.213 | 19 | 123 |
| switch1 | ether4 | 23.713 | 34.213 | 34 | 19 |
| switch1 | ether5 | 23.713 | 34.213 | 130 | 11 |
| switch1 | ether6 | 23.713 | 34.213 | 110 | 107 |
| switch1 | ether7 | 23.713 | 34.213 | 111 | 106 |
| switch1 | bond-vrrp-backup | 23.713 | 34.213 | 34 | 19 |
| switch1 | bond-vrrp-primary | 23.713 | 34.213 | 19 | 123 |
| switch1 | bridge | 23.713 | 34.213 | 0 | 3 |
| switch1 | host3 | 23.713 | 34.213 | 130 | 11 |
| switch1 | host4 | 23.713 | 34.213 | 110 | 107 |
| switch1 | host5 | 23.713 | 34.213 | 111 | 106 |
| switch1 | lo | 23.713 | 34.213 | 1 | 1 |
| switch1 | mgmt | 23.713 | 34.213 | 306 | 233 |
| switch2 | ether1 | 23.713 | 34.213 | 296 | 240 |
| switch2 | ether2 | 23.713 | 34.213 | 38 | 50 |
| switch2 | ether3 | 23.713 | 34.213 | 112 | 17 |
| switch2 | ether4 | 23.713 | 34.213 | 21 | 13 |
| switch2 | ether5 | 23.713 | 34.213 | 24 | 106 |
| switch2 | ether6 | 23.713 | 34.213 | 110 | 106 |
| switch2 | ether7 | 23.713 | 34.213 | 110 | 106 |
| switch2 | bond-vrrp-backup | 23.713 | 34.213 | 21 | 13 |
| switch2 | bond-vrrp-primary | 23.713 | 34.213 | 112 | 17 |
| switch2 | bridge | 23.713 | 34.213 | 0 | 3 |
| switch2 | host3 | 23.713 | 34.213 | 24 | 106 |
| switch2 | host4 | 23.713 | 34.213 | 110 | 106 |
| switch2 | host5 | 23.713 | 34.213 | 110 | 106 |
| switch2 | lo | 23.713 | 34.213 | 1 | 1 |
| switch2 | mgmt | 23.713 | 34.213 | 298 | 242 |

**After the cable returns**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.213 | 154.213 | 3539 | 2765 |
| switch1 | ether2 | 34.213 | 154.213 | 457 | 334 |
| switch1 | ether3 | 34.213 | 154.213 | 147 | 1410 |
| switch1 | ether4 | 34.213 | 154.213 | 267 | 126 |
| switch1 | ether5 | 34.213 | 154.213 | 1435 | 120 |
| switch1 | ether6 | 34.213 | 154.213 | 1285 | 1271 |
| switch1 | ether7 | 34.213 | 154.213 | 1285 | 1271 |
| switch1 | bond-vrrp-backup | 34.213 | 154.213 | 267 | 126 |
| switch1 | bond-vrrp-primary | 34.213 | 154.213 | 147 | 1410 |
| switch1 | bridge | 34.213 | 154.213 | 0 | 12 |
| switch1 | host3 | 34.213 | 154.213 | 1435 | 120 |
| switch1 | host4 | 34.213 | 154.213 | 1285 | 1271 |
| switch1 | host5 | 34.213 | 154.213 | 1285 | 1271 |
| switch1 | lo | 34.213 | 154.213 | 4 | 4 |
| switch1 | mgmt | 34.213 | 154.213 | 3547 | 2772 |
| switch2 | ether1 | 34.213 | 154.213 | 3566 | 2773 |
| switch2 | ether2 | 34.213 | 154.213 | 334 | 457 |
| switch2 | ether3 | 34.213 | 154.213 | 1296 | 136 |
| switch2 | ether4 | 34.213 | 154.213 | 147 | 125 |
| switch2 | ether5 | 34.213 | 154.213 | 164 | 1272 |
| switch2 | ether6 | 34.213 | 154.213 | 1283 | 1269 |
| switch2 | ether7 | 34.213 | 154.213 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 34.213 | 154.213 | 147 | 125 |
| switch2 | bond-vrrp-primary | 34.213 | 154.213 | 1296 | 136 |
| switch2 | bridge | 34.213 | 154.213 | 0 | 12 |
| switch2 | host3 | 34.213 | 154.213 | 164 | 1272 |
| switch2 | host4 | 34.213 | 154.213 | 1283 | 1269 |
| switch2 | host5 | 34.213 | 154.213 | 1283 | 1269 |
| switch2 | lo | 34.213 | 154.213 | 4 | 4 |
| switch2 | mgmt | 34.213 | 154.213 | 3574 | 2780 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.213 | 184.213 | 895 | 685 |
| switch1 | ether2 | 154.213 | 184.213 | 112 | 83 |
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
| switch1 | mgmt | 154.213 | 184.213 | 897 | 687 |
| switch2 | ether1 | 154.213 | 184.213 | 891 | 697 |
| switch2 | ether2 | 154.213 | 184.213 | 83 | 112 |
| switch2 | ether3 | 154.213 | 184.213 | 325 | 34 |
| switch2 | ether4 | 154.213 | 184.213 | 38 | 31 |
| switch2 | ether5 | 154.213 | 184.213 | 41 | 318 |
| switch2 | ether6 | 154.213 | 184.213 | 320 | 317 |
| switch2 | ether7 | 154.213 | 184.213 | 320 | 317 |
| switch2 | bond-vrrp-backup | 154.213 | 184.213 | 38 | 31 |
| switch2 | bond-vrrp-primary | 154.213 | 184.213 | 325 | 34 |
| switch2 | bridge | 154.213 | 184.213 | 0 | 3 |
| switch2 | host3 | 154.213 | 184.213 | 41 | 318 |
| switch2 | host4 | 154.213 | 184.213 | 320 | 317 |
| switch2 | host5 | 154.213 | 184.213 | 320 | 317 |
| switch2 | lo | 154.213 | 184.213 | 1 | 1 |
| switch2 | mgmt | 154.213 | 184.213 | 893 | 699 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 923 samples, 0 unreachable, longest interval 0.200943 s.
- host5 · 923 samples, 0 unreachable, longest interval 0.207816 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.086 | 3.915 | 43 | 43 |
| host4 | eth2 | -0.086 | 3.915 | 43 | 48 |
| host5 | eth1 | -0.078 | 3.924 | 43 | 43 |
| host5 | eth2 | -0.078 | 3.924 | 43 | 48 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.915 | 13.919 | 107 | 106 |
| host4 | eth2 | 3.915 | 13.919 | 106 | 105 |
| host5 | eth1 | 3.924 | 13.928 | 107 | 106 |
| host5 | eth2 | 3.924 | 13.928 | 106 | 105 |

**Withdraw the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.919 | 23.924 | 105 | 106 |
| host4 | eth2 | 13.919 | 23.924 | 105 | 105 |
| host5 | eth1 | 13.928 | 23.931 | 106 | 105 |
| host5 | eth2 | 13.928 | 23.931 | 105 | 105 |

**Restore the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 23.924 | 34.128 | 109 | 112 |
| host4 | eth2 | 23.924 | 34.128 | 108 | 113 |
| host5 | eth1 | 23.931 | 34.136 | 108 | 113 |
| host5 | eth2 | 23.931 | 34.136 | 108 | 113 |

**After the cable returns**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.128 | 154.178 | 1272 | 1287 |
| host4 | eth2 | 34.128 | 154.178 | 1270 | 1283 |
| host5 | eth1 | 34.136 | 154.186 | 1272 | 1287 |
| host5 | eth2 | 34.136 | 154.186 | 1270 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 154.178 | 184.191 | 317 | 320 |
| host4 | eth2 | 154.178 | 184.191 | 317 | 321 |
| host5 | eth1 | 154.186 | 184.198 | 317 | 320 |
| host5 | eth2 | 154.186 | 184.198 | 317 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.365 | test | backup-member-loss started in lab small-rstp-vrrp |
| -0.695 | state | lab state before the test, try 1: pass |
| -0.665 | switch1 log | script,info networka backup-member-loss start |
| -0.625 | switch2 log | script,info networka backup-member-loss start |
| -0.586 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.548 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.544 | switch log | marker 'networka backup-member-loss start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.288 | state | check before the steps: pass |
| -0.288 | state | All four CHRs run the selected RouterOS build. pass |
| -0.288 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.288 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.288 | state | Both peers use the selected fallback setting. pass |
| -0.288 | state | The two router bonds can collect and distribute on both members. pass |
| -0.288 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.288 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.288 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.288 | state | watching MLAG state on switch1, switch2 |
| -0.288 | state | watching host bonds on host4, host5 |
| -0.288 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.288 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.287 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.287 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:53:05 |
| -0.287 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:53:05 |
| -0.286 | vrrp-primary VRRP | master (read ended at -0.262 s) |
| -0.286 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:53:06 |
| -0.286 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:53:06 |
| -0.286 | vrrp-backup VRRP | backup (read ended at -0.251 s) |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at host4:bond0 |
| -0.063 | capture | started at host4:eth1 |
| -0.063 | capture | started at host4:eth2 |
| -0.063 | capture | started at host5:bond0 |
| -0.063 | capture | started at host5:eth1 |
| -0.063 | capture | started at host5:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch1:eth3 |
| -0.063 | capture | started at switch2:eth1 |
| -0.062 | capture | started at vrrp-backup:eth1 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.999 | quiet window | clean |
| 3.999 | state | watching bridge host entries on switch1, switch2 |
| 4.000 | step | Steady traffic |
| 4.000 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.005 s) |
| 4.499 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.504 s) |
| 14.000 | step | Withdraw the backup's cable to switch1 |
| 14.041 | cable | vrrp-backup:eth1 set down |
| 14.041 | cable | vrrp-backup:eth1 down at both ends |
| 14.094 | switch1 log | interface,info bond-vrrp-backup link down |
| 14.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.644 | vrrp-backup log | interface,info ether2 link down |
| 14.807 | switch1 log | interface,info ether4 link down |
| 24.114 | state | Withdraw the backup's cable to switch1 pass |
| 24.114 | step | Restore the backup's cable to switch1 |
| 24.139 | cable | vrrp-backup:eth1 set up |
| 24.139 | cable | vrrp-backup:eth1 up at both ends |
| 24.214 | switch1 log | interface,info bond-vrrp-backup link up |
| 24.218 | switch1 log | bridge,stp bond-vrrp-backup:0  becomes Designated |
| 24.218 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_SYNCED |
| 24.218 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_LEARN |
| 24.218 | switch1 log | bridge,stp bond-vrrp-backup:0  learning |
| 24.218 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_FORWARD |
| 24.218 | switch1 log | bridge,stp bond-vrrp-backup:0  forwarding |
| 24.658 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.808 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 34.217 | state | Restore the backup's cable to switch1 pass |
| 34.217 | step | After the cable returns |
| 43.073 | switch2:eth2 ingress #6 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 88.129 | switch2:eth2 ingress #11 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 133.185 | switch2:eth2 ingress #14 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 154.218 | step | Final observation |
| 178.241 | switch2:eth2 ingress #19 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 184.220 | state | bridge host-entry sampling stopped |
| 184.223 | state | MLAG-state sampling stopped |
| 184.248 | state | host-bond sampling stopped |
| 184.248 | state | VRRP sampling stopped |
| 184.248 | steps | last step ended |
| 185.126 | state | check after the steps: pass |
| 185.126 | state | All four CHRs run the selected RouterOS build. pass |
| 185.126 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 185.126 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 185.126 | state | Both peers use the selected fallback setting. pass |
| 185.126 | state | The two router bonds can collect and distribute on both members. pass |
| 185.126 | state | Both bond members of all three hosts can collect and distribute. pass |
| 185.126 | state | The primary owns the VRRP address and the backup is ready. pass |
| 185.126 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 185.126 | streams | measurement ended; captures wait for final replies |
| 185.659 | stopped | captures and streams stopped |
| 185.680 | switch1 log | script,info networka backup-member-loss end |
| 185.725 | switch2 log | script,info networka backup-member-loss end |
| 185.753 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.777 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.779 | switch log | marker 'networka backup-member-loss end' written on switch1, switch2, vrrp-backup, vrrp-primary |
