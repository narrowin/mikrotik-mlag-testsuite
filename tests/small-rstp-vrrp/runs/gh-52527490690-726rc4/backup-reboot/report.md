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

- Uptime before dispatch was 63 s. The switch reported 4 s at +7.29283 s.
- Full lab state was pass at +15.4819 s, against a 180 s limit.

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
| switch1:eth1 | eth.type == 0x88b5 | 44 | 4.069104 | 13.061175 | 13.061175 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 44 | 4.069118 | 13.061184 | 13.061184 | pass |

## Frame counts · After the backup rejoins

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 570 | 40.065822 | 159.067638 | 159.067638 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 570 | 40.065808 | 159.067648 | 159.067648 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 160.067066 | 189.063636 | 189.063636 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 160.06705 | 189.063645 | 189.063645 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 910 frames (455 from 52:54:00:a6:34:01, 455 from 52:54:00:fa:48:01), most in 10 s: 56, from 173.07 s (Final observation), most in 1 s: 12 · pass.
- switch2:eth1 · 910 frames (455 from 52:54:00:a6:34:01, 455 from 52:54:00:fa:48:01), most in 10 s: 56, from 173.07 s (Final observation), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 371 samples across 4 steps, longest interval 0.500369 s.
- switch2 · 372 samples across 4 steps, longest interval 0.500421 s.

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
| switch1:eth1 | 00:00:5e:00:01:14 | MNDP 14 |
| switch1:eth2 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 186 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch2:eth1 | 00:00:5e:00:01:14 | CDP 6, VRRP 186 |
| switch2:eth2 | 00:00:5e:00:01:14 | ARP 6, MNDP 14 |
| switch2:eth3 | 00:00:5e:00:01:14 | 0 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.015514 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.015682 | switch2:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.015959 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.016123 | switch2:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.017099 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.017246 | switch2:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.017430 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.017606 | switch2:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.018505 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.018630 | switch2:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.019604 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.019764 | switch2:eth1 | 34 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.020730 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.020908 | switch2:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.021811 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.021971 | switch2:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.022947 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.023145 | switch2:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.024083 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.024226 | switch2:eth1 | 46 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.025336 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.025749 | switch2:eth1 | 50 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.026150 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.026365 | switch2:eth1 | 53 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.027250 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.027426 | switch2:eth1 | 56 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.027878 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.028100 | switch2:eth1 | 59 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.028762 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.028948 | switch2:eth1 | 62 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.029840 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.029991 | switch2:eth1 | 67 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.030946 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.031117 | switch2:eth1 | 70 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.032082 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.032245 | switch2:eth1 | 73 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.033215 | switch1:eth2 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.033399 | switch2:eth1 | 76 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 23.034309 | switch1:eth2 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.034444 | switch2:eth1 | 79 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 29.505380 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 30.489796 | switch1:eth2 | 34 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 30.489827 | switch1:eth2 | 35 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:76:86:00 | 5fe80312a1cb55f9 |
| 30.489924 | switch2:eth2 | 6 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2441f803c1263a2b |
| 30.489998 | switch2:eth1 | 107 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 30.489999 | switch2:eth2 | 7 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1d8597f621801cf3 |
| 30.490521 | switch1:eth1 | 78 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7d708d5499f99c6c |
| 30.490552 | switch1:eth1 | 79 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 61a81cca7c12c124 |
| 51.027425 | switch2:eth2 | 8 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 7b23e7109a928def |
| 51.027469 | switch2:eth2 | 9 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1403c302d95458d5 |
| 51.027723 | switch1:eth1 | 128 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | f634cd47247795db |
| 51.027837 | switch1:eth1 | 129 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | af1838c5ba3bd276 |
| 58.689355 | switch2:eth2 | 10 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 60.494571 | switch2:eth2 | 11 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | af5449c5926bbf89 |
| 60.494589 | switch2:eth2 | 12 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 13c1b2808ec8039f |
| 60.494610 | switch1:eth2 | 66 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 60.494622 | switch1:eth2 | 67 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:76:86:00 | 5fe80312a1cb55f9 |
| 60.495042 | switch1:eth1 | 154 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | dc6da6c451c0c3e0 |
| 60.495067 | switch1:eth1 | 155 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6e751a2c8c67dc2e |
| 60.495132 | switch2:eth1 | 210 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 87.873392 | switch2:eth2 | 13 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 90.490334 | switch2:eth2 | 14 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 272d36dc00e42b5b |
| 90.490357 | switch2:eth2 | 15 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5a4d73cd80ae7caf |
| 90.490379 | switch1:eth2 | 98 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 90.490394 | switch1:eth2 | 99 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:76:86:00 | 5fe80312a1cb55f9 |
| 90.490728 | switch2:eth1 | 311 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 90.490776 | switch1:eth1 | 226 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | f3befc5a564ada5a |
| 90.490792 | switch1:eth1 | 227 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3787e85324436987 |
| 117.057371 | switch2:eth2 | 16 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 120.497472 | switch2:eth2 | 17 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 96d460a3b5a75cd9 |
| 120.497486 | switch2:eth2 | 18 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | f6fb0184334eda83 |
| 120.497516 | switch1:eth2 | 130 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 120.497534 | switch1:eth2 | 131 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:76:86:00 | 5fe80312a1cb55f9 |
| 120.497839 | switch2:eth1 | 414 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 120.497893 | switch1:eth1 | 300 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 240d3b95764f643f |
| 120.497909 | switch1:eth1 | 301 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3907d919848ea3e4 |
| 146.241425 | switch2:eth2 | 19 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 150.498431 | switch1:eth2 | 162 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 150.498447 | switch1:eth2 | 163 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:76:86:00 | 5fe80312a1cb55f9 |
| 150.498517 | switch2:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6f6bf0db9c42e6a2 |
| 150.498528 | switch2:eth2 | 21 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 610cc671da83e452 |
| 150.498635 | switch2:eth1 | 516 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 150.498830 | switch1:eth1 | 373 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 8cf8b934de44e252 |
| 150.498846 | switch1:eth1 | 374 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 49b1b101e5ba3456 |
| 175.425388 | switch2:eth2 | 22 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 180.493587 | switch2:eth2 | 23 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5f6d65fabf0d2bde |
| 180.493606 | switch2:eth2 | 24 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c375e3d85a8d29fd |
| 180.493630 | switch1:eth2 | 194 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 180.493648 | switch1:eth2 | 195 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:76:86:00 | 5fe80312a1cb55f9 |
| 180.493907 | switch1:eth1 | 447 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 95d63eb6a7915bc7 |
| 180.494058 | switch2:eth1 | 619 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 180.494128 | switch1:eth1 | 448 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9e442f865659897d |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 380 samples, 0 unreachable, longest interval 0.500777 s.
- vrrp-backup · 368 samples, 2 unreachable, longest interval 5.49999 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 380 samples, 0 unreachable, longest interval 0.500568 s.
- switch2 · 380 samples, 0 unreachable, longest interval 0.500551 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the VRRP backup**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.241 | 3.759 | 186 | 135 |
| switch1 | ether2 | -0.241 | 3.759 | 35 | 27 |
| switch1 | ether3 | -0.241 | 3.759 | 20 | 54 |
| switch1 | ether4 | -0.241 | 3.759 | 25 | 8 |
| switch1 | ether5 | -0.241 | 3.759 | 60 | 8 |
| switch1 | ether6 | -0.241 | 3.759 | 48 | 43 |
| switch1 | ether7 | -0.241 | 3.759 | 47 | 43 |
| switch1 | bond-vrrp-backup | -0.241 | 3.759 | 25 | 8 |
| switch1 | bond-vrrp-primary | -0.241 | 3.759 | 20 | 54 |
| switch1 | bridge | -0.241 | 3.759 | 0 | 3 |
| switch1 | host3 | -0.241 | 3.759 | 60 | 8 |
| switch1 | host4 | -0.241 | 3.759 | 48 | 43 |
| switch1 | host5 | -0.241 | 3.759 | 47 | 43 |
| switch1 | lo | -0.241 | 3.759 | 1 | 1 |
| switch1 | mgmt | -0.241 | 3.759 | 189 | 133 |
| switch2 | ether1 | -0.241 | 3.759 | 190 | 137 |
| switch2 | ether2 | -0.241 | 3.759 | 27 | 35 |
| switch2 | ether3 | -0.241 | 3.759 | 49 | 13 |
| switch2 | ether4 | -0.241 | 3.759 | 15 | 8 |
| switch2 | ether5 | -0.241 | 3.759 | 20 | 42 |
| switch2 | ether6 | -0.241 | 3.759 | 47 | 42 |
| switch2 | ether7 | -0.241 | 3.759 | 47 | 42 |
| switch2 | bond-vrrp-backup | -0.241 | 3.759 | 15 | 8 |
| switch2 | bond-vrrp-primary | -0.241 | 3.759 | 49 | 13 |
| switch2 | bridge | -0.241 | 3.759 | 0 | 3 |
| switch2 | host3 | -0.241 | 3.759 | 20 | 42 |
| switch2 | host4 | -0.241 | 3.759 | 47 | 42 |
| switch2 | host5 | -0.241 | 3.759 | 47 | 42 |
| switch2 | lo | -0.241 | 3.759 | 1 | 1 |
| switch2 | mgmt | -0.241 | 3.759 | 192 | 136 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.759 | 13.759 | 294 | 208 |
| switch1 | ether2 | 3.759 | 13.759 | 35 | 22 |
| switch1 | ether3 | 3.759 | 13.759 | 11 | 115 |
| switch1 | ether4 | 3.759 | 13.759 | 21 | 10 |
| switch1 | ether5 | 3.759 | 13.759 | 115 | 10 |
| switch1 | ether6 | 3.759 | 13.759 | 106 | 106 |
| switch1 | ether7 | 3.759 | 13.759 | 107 | 106 |
| switch1 | bond-vrrp-backup | 3.759 | 13.759 | 21 | 10 |
| switch1 | bond-vrrp-primary | 3.759 | 13.759 | 11 | 115 |
| switch1 | host3 | 3.759 | 13.759 | 115 | 10 |
| switch1 | host4 | 3.759 | 13.759 | 106 | 106 |
| switch1 | host5 | 3.759 | 13.759 | 107 | 106 |
| switch1 | mgmt | 3.759 | 13.759 | 293 | 208 |
| switch2 | ether1 | 3.759 | 13.759 | 293 | 234 |
| switch2 | ether2 | 3.759 | 13.759 | 22 | 35 |
| switch2 | ether3 | 3.759 | 13.759 | 105 | 9 |
| switch2 | ether4 | 3.759 | 13.759 | 9 | 10 |
| switch2 | ether5 | 3.759 | 13.759 | 9 | 105 |
| switch2 | ether6 | 3.759 | 13.759 | 105 | 105 |
| switch2 | ether7 | 3.759 | 13.759 | 105 | 105 |
| switch2 | bond-vrrp-backup | 3.759 | 13.759 | 9 | 10 |
| switch2 | bond-vrrp-primary | 3.759 | 13.759 | 105 | 9 |
| switch2 | host3 | 3.759 | 13.759 | 9 | 105 |
| switch2 | host4 | 3.759 | 13.759 | 105 | 105 |
| switch2 | host5 | 3.759 | 13.759 | 105 | 105 |
| switch2 | mgmt | 3.759 | 13.759 | 293 | 233 |

**Reboot the VRRP backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.759 | 39.259 | 802 | 593 |
| switch1 | ether2 | 13.759 | 39.259 | 99 | 73 |
| switch1 | ether3 | 13.759 | 39.259 | 32 | 294 |
| switch1 | ether4 | 13.759 | 39.259 | 53 | 40 |
| switch1 | ether5 | 13.759 | 39.259 | 300 | 25 |
| switch1 | ether6 | 13.759 | 39.259 | 269 | 265 |
| switch1 | ether7 | 13.759 | 39.259 | 269 | 265 |
| switch1 | bond-vrrp-backup | 13.759 | 39.259 | 53 | 40 |
| switch1 | bond-vrrp-primary | 13.759 | 39.259 | 32 | 294 |
| switch1 | bridge | 13.759 | 39.259 | 0 | 3 |
| switch1 | host3 | 13.759 | 39.259 | 300 | 25 |
| switch1 | host4 | 13.759 | 39.259 | 269 | 265 |
| switch1 | host5 | 13.759 | 39.259 | 269 | 265 |
| switch1 | lo | 13.759 | 39.259 | 1 | 1 |
| switch1 | mgmt | 13.759 | 39.259 | 804 | 593 |
| switch2 | ether1 | 13.759 | 39.259 | 803 | 601 |
| switch2 | ether2 | 13.759 | 39.259 | 73 | 99 |
| switch2 | ether3 | 13.759 | 39.259 | 271 | 30 |
| switch2 | ether4 | 13.759 | 39.259 | 32 | 28 |
| switch2 | ether5 | 13.759 | 39.259 | 37 | 265 |
| switch2 | ether6 | 13.759 | 39.259 | 267 | 264 |
| switch2 | ether7 | 13.759 | 39.259 | 267 | 264 |
| switch2 | bond-vrrp-backup | 13.759 | 39.259 | 32 | 28 |
| switch2 | bond-vrrp-primary | 13.759 | 39.259 | 271 | 30 |
| switch2 | bridge | 13.759 | 39.259 | 0 | 3 |
| switch2 | host3 | 13.759 | 39.259 | 37 | 265 |
| switch2 | host4 | 13.759 | 39.259 | 267 | 264 |
| switch2 | host5 | 13.759 | 39.259 | 267 | 264 |
| switch2 | lo | 13.759 | 39.259 | 1 | 1 |
| switch2 | mgmt | 13.759 | 39.259 | 805 | 601 |

**After the backup rejoins**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.259 | 159.259 | 3518 | 2631 |
| switch1 | ether2 | 39.259 | 159.259 | 456 | 339 |
| switch1 | ether3 | 39.259 | 159.259 | 146 | 1410 |
| switch1 | ether4 | 39.259 | 159.259 | 266 | 126 |
| switch1 | ether5 | 39.259 | 159.259 | 1434 | 121 |
| switch1 | ether6 | 39.259 | 159.259 | 1284 | 1272 |
| switch1 | ether7 | 39.259 | 159.259 | 1284 | 1272 |
| switch1 | bond-vrrp-backup | 39.259 | 159.259 | 266 | 126 |
| switch1 | bond-vrrp-primary | 39.259 | 159.259 | 146 | 1410 |
| switch1 | bridge | 39.259 | 159.259 | 0 | 12 |
| switch1 | host3 | 39.259 | 159.259 | 1434 | 121 |
| switch1 | host4 | 39.259 | 159.259 | 1284 | 1272 |
| switch1 | host5 | 39.259 | 159.259 | 1284 | 1272 |
| switch1 | lo | 39.259 | 159.259 | 4 | 4 |
| switch1 | mgmt | 39.259 | 159.259 | 3526 | 2638 |
| switch2 | ether1 | 39.259 | 159.259 | 3521 | 2655 |
| switch2 | ether2 | 39.259 | 159.259 | 339 | 456 |
| switch2 | ether3 | 39.259 | 159.259 | 1300 | 141 |
| switch2 | ether4 | 39.259 | 159.259 | 152 | 127 |
| switch2 | ether5 | 39.259 | 159.259 | 172 | 1274 |
| switch2 | ether6 | 39.259 | 159.259 | 1284 | 1270 |
| switch2 | ether7 | 39.259 | 159.259 | 1284 | 1270 |
| switch2 | bond-vrrp-backup | 39.259 | 159.259 | 152 | 127 |
| switch2 | bond-vrrp-primary | 39.259 | 159.259 | 1300 | 141 |
| switch2 | bridge | 39.259 | 159.259 | 0 | 12 |
| switch2 | host3 | 39.259 | 159.259 | 172 | 1274 |
| switch2 | host4 | 39.259 | 159.259 | 1284 | 1270 |
| switch2 | host5 | 39.259 | 159.259 | 1284 | 1270 |
| switch2 | lo | 39.259 | 159.259 | 4 | 4 |
| switch2 | mgmt | 39.259 | 159.259 | 3529 | 2662 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 159.259 | 189.259 | 890 | 653 |
| switch1 | ether2 | 159.259 | 189.259 | 113 | 84 |
| switch1 | ether3 | 159.259 | 189.259 | 36 | 352 |
| switch1 | ether4 | 159.259 | 189.259 | 67 | 31 |
| switch1 | ether5 | 159.259 | 189.259 | 359 | 28 |
| switch1 | ether6 | 159.259 | 189.259 | 322 | 317 |
| switch1 | ether7 | 159.259 | 189.259 | 322 | 317 |
| switch1 | bond-vrrp-backup | 159.259 | 189.259 | 67 | 31 |
| switch1 | bond-vrrp-primary | 159.259 | 189.259 | 36 | 352 |
| switch1 | bridge | 159.259 | 189.259 | 0 | 3 |
| switch1 | host3 | 159.259 | 189.259 | 359 | 28 |
| switch1 | host4 | 159.259 | 189.259 | 322 | 317 |
| switch1 | host5 | 159.259 | 189.259 | 322 | 317 |
| switch1 | lo | 159.259 | 189.259 | 1 | 1 |
| switch1 | mgmt | 159.259 | 189.259 | 892 | 655 |
| switch2 | ether1 | 159.259 | 189.259 | 882 | 650 |
| switch2 | ether2 | 159.259 | 189.259 | 84 | 113 |
| switch2 | ether3 | 159.259 | 189.259 | 325 | 34 |
| switch2 | ether4 | 159.259 | 189.259 | 37 | 31 |
| switch2 | ether5 | 159.259 | 189.259 | 41 | 318 |
| switch2 | ether6 | 159.259 | 189.259 | 321 | 317 |
| switch2 | ether7 | 159.259 | 189.259 | 321 | 317 |
| switch2 | bond-vrrp-backup | 159.259 | 189.259 | 37 | 31 |
| switch2 | bond-vrrp-primary | 159.259 | 189.259 | 325 | 34 |
| switch2 | bridge | 159.259 | 189.259 | 0 | 3 |
| switch2 | host3 | 159.259 | 189.259 | 41 | 318 |
| switch2 | host4 | 159.259 | 189.259 | 321 | 317 |
| switch2 | host5 | 159.259 | 189.259 | 321 | 317 |
| switch2 | lo | 159.259 | 189.259 | 1 | 1 |
| switch2 | mgmt | 159.259 | 189.259 | 884 | 652 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 949 samples, 0 unreachable, longest interval 0.205979 s.
- host5 · 949 samples, 0 unreachable, longest interval 0.205973 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.040 | 3.962 | 42 | 42 |
| host4 | eth2 | -0.040 | 3.962 | 42 | 47 |
| host5 | eth1 | -0.040 | 3.962 | 42 | 42 |
| host5 | eth2 | -0.040 | 3.962 | 42 | 47 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.962 | 13.767 | 104 | 104 |
| host4 | eth2 | 3.962 | 13.767 | 103 | 103 |
| host5 | eth1 | 3.962 | 13.967 | 106 | 106 |
| host5 | eth2 | 3.962 | 13.967 | 105 | 105 |

**Reboot the VRRP backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.767 | 39.384 | 273 | 276 |
| host4 | eth2 | 13.767 | 39.384 | 272 | 275 |
| host5 | eth1 | 13.967 | 39.384 | 271 | 274 |
| host5 | eth2 | 13.967 | 39.384 | 270 | 273 |

**After the backup rejoins**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 39.384 | 159.440 | 1271 | 1285 |
| host4 | eth2 | 39.384 | 159.440 | 1269 | 1283 |
| host5 | eth1 | 39.384 | 159.439 | 1271 | 1285 |
| host5 | eth2 | 39.384 | 159.439 | 1269 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 159.440 | 189.454 | 318 | 321 |
| host4 | eth2 | 159.440 | 189.454 | 318 | 322 |
| host5 | eth1 | 159.439 | 189.454 | 318 | 321 |
| host5 | eth2 | 159.439 | 189.454 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.241 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.639 | state | lab state before the test, try 1: pass |
| -0.604 | switch1 log | script,info networka backup-reboot start |
| -0.571 | switch2 log | script,info networka backup-reboot start |
| -0.538 | vrrp-backup log | script,info networka backup-reboot start |
| -0.500 | vrrp-primary log | script,info networka backup-reboot start |
| -0.495 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.242 | state | check before the steps: pass |
| -0.242 | state | All four CHRs run the selected RouterOS build. pass |
| -0.242 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.242 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.242 | state | Both peers use the selected fallback setting. pass |
| -0.242 | state | The two router bonds can collect and distribute on both members. pass |
| -0.242 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.242 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.242 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.241 | state | watching MLAG state on switch1, switch2 |
| -0.241 | state | watching host bonds on host4, host5 |
| -0.241 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.241 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.241 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.240 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a6:34:06 |
| -0.240 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a6:34:06 |
| -0.240 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a6:34:05 |
| -0.240 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a6:34:05 |
| -0.240 | vrrp-primary VRRP | master (read ended at -0.196 s) |
| -0.239 | vrrp-backup VRRP | backup (read ended at -0.196 s) |
| -0.119 | capture | started at host3:bond0 |
| -0.119 | capture | started at host4:bond0 |
| -0.119 | capture | started at host4:eth1 |
| -0.119 | capture | started at host4:eth2 |
| -0.119 | capture | started at host5:bond0 |
| -0.119 | capture | started at host5:eth1 |
| -0.119 | capture | started at host5:eth2 |
| -0.068 | capture | started at switch1:eth1 |
| -0.068 | capture | started at switch2:eth1 |
| -0.014 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.011 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.011 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.966 | quiet window | clean |
| 3.966 | state | watching bridge host entries on switch1, switch2 |
| 3.967 | step | Steady traffic |
| 3.967 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.970 s) |
| 4.466 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.470 s) |
| 13.967 | step | Reboot the VRRP backup |
| 14.051 | reboot | dispatching the reboot to vrrp-backup |
| 14.095 | reboot | vrrp-backup command returned: accepted |
| 14.261 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.263 s) |
| 20.261 | vrrp-backup VRRP | backup (read ended at 21.387 s) |
| 20.649 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP |
| 20.649 | vrrp-backup log | interface,info lo link up |
| 20.649 | vrrp-backup log | interface,info mgmt link up |
| 20.649 | vrrp-backup log | interface,info uplink link up |
| 22.932 | recovery | full lab state after reboot of vrrp-backup: fail |
| 29.505 | switch2:eth2 ingress #5 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 29.533 | recovery | full lab state after reboot of vrrp-backup: pass |
| 39.534 | step | After the backup rejoins |
| 58.689 | switch2:eth2 ingress #10 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 87.873 | switch2:eth2 ingress #13 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 117.057 | switch2:eth2 ingress #16 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 146.241 | switch2:eth2 ingress #19 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 159.534 | step | Final observation |
| 175.425 | switch2:eth2 ingress #22 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 189.534 | state | bridge host-entry sampling stopped |
| 189.535 | state | MLAG-state sampling stopped |
| 189.535 | state | host-bond sampling stopped |
| 189.535 | state | VRRP sampling stopped |
| 189.535 | steps | last step ended |
| 190.410 | state | check after the steps: pass |
| 190.410 | state | All four CHRs run the selected RouterOS build. pass |
| 190.410 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 190.410 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 190.410 | state | Both peers use the selected fallback setting. pass |
| 190.410 | state | The two router bonds can collect and distribute on both members. pass |
| 190.410 | state | Both bond members of all three hosts can collect and distribute. pass |
| 190.410 | state | The primary owns the VRRP address and the backup is ready. pass |
| 190.410 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 190.411 | streams | measurement ended; captures wait for final replies |
| 190.940 | stopped | captures and streams stopped |
| 190.971 | switch1 log | script,info networka backup-reboot end |
| 190.994 | switch2 log | script,info networka backup-reboot end |
| 191.024 | vrrp-backup log | script,info networka backup-reboot end |
| 191.050 | vrrp-primary log | script,info networka backup-reboot end |
| 191.051 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
