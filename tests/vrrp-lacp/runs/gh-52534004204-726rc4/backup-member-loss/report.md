# PASS — backup-member-loss

Take down and restore one of the VRRP backup's cables and measure virtual MAC placement and traffic across local LACP bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Take down the backup's first cable | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Take down the backup's first cable | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's first cable | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's first cable | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Take down the backup's first cable state** · pass
- The backup still has a working member and both VRRP roles remain the same. · pass

**Restore the backup's first cable state** · pass
- Both of the backup's bond members collect and distribute again. · pass

**quiet window** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Bridge host entries

**pass**
- switch1 · 360 samples across 5 steps, longest interval 0.500164 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Take down the backup's first cable | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Restore the backup's first cable | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 180 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 4, MNDP 14 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch1:eth5 | 00:00:5e:00:01:14 | 0 |
| switch1:eth6 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.092681 | switch1:eth1 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.093683 | switch1:eth1 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.094782 | switch1:eth1 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.095836 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.096574 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.097622 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.097677 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.098760 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.099790 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.100966 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.102026 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.103144 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.104224 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.105264 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.106060 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.107141 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.107243 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.108292 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.109350 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.110483 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 28.348161 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ed27f331bc804415 |
| 28.348193 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | b65181ac4c126bee |
| 32.355574 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6bfe3c32754ef656 |
| 32.355592 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 0ea0236ae9397fc7 |
| 32.355607 | switch1:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 32.355664 | switch1:eth1 | 38 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:55:86:00 | 6ef632a019ffdec0 |
| 41.997862 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 62.357277 | switch1:eth1 | 69 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 62.357296 | switch1:eth1 | 70 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:55:86:00 | 6ef632a019ffdec0 |
| 62.357351 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 89e2d60229d5b7e0 |
| 62.357383 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1778977fe4fd6496 |
| 87.053544 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 92.357170 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9846c89cd224ec9a |
| 92.357190 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 11291299bdb6b579 |
| 92.357204 | switch1:eth1 | 101 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 92.357221 | switch1:eth1 | 102 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:55:86:00 | 6ef632a019ffdec0 |
| 122.351801 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 866940f0e7993400 |
| 122.351820 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3ab8f0f17d1388a1 |
| 122.351834 | switch1:eth1 | 133 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 122.351849 | switch1:eth1 | 134 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:55:86:00 | 6ef632a019ffdec0 |
| 132.108691 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 152.352975 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | c8f62b4c22df4b17 |
| 152.352992 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | ceade12862d43352 |
| 152.353014 | switch1:eth1 | 165 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 152.353078 | switch1:eth1 | 166 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:55:86:00 | 6ef632a019ffdec0 |
| 177.164666 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 182.355522 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 585c5a524b0406c3 |
| 182.355541 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 381532ec03184466 |
| 182.355566 | switch1:eth1 | 197 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 182.355659 | switch1:eth1 | 198 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:55:86:00 | 6ef632a019ffdec0 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 369 samples, 0 unreachable, longest interval 0.500391 s.
- vrrp-backup · 369 samples, 0 unreachable, longest interval 0.500518 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.089 | test | backup-member-loss started in lab vrrp-lacp |
| -0.515 | state | lab state before the test, try 1: pass |
| -0.482 | switch1 log | script,info networka backup-member-loss start |
| -0.448 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.426 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.423 | switch log | marker 'networka backup-member-loss start' written on switch1, vrrp-backup, vrrp-primary |
| -0.170 | state | check before the steps: pass |
| -0.170 | state | All three CHRs run the selected RouterOS build. pass |
| -0.170 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| -0.170 | state | Both members of each LACP bond can collect and distribute. pass |
| -0.170 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.170 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| -0.170 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.169 | vrrp-primary VRRP | master (read ended at -0.115 s) |
| -0.169 | vrrp-backup VRRP | backup (read ended at -0.125 s) |
| -0.106 | capture | started at host3:bond0 |
| -0.106 | capture | started at switch1:eth3 |
| -0.106 | capture | started at vrrp-backup:eth1 |
| -0.004 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:bond0 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.730 | quiet window | clean |
| 3.730 | state | watching bridge host entries on switch1 |
| 3.731 | step | Steady traffic |
| 3.731 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.735 s) |
| 13.731 | step | Take down the backup's first cable |
| 13.763 | cable | vrrp-backup:eth1 set down |
| 13.763 | cable | vrrp-backup:eth1 down at both ends |
| 13.855 | vrrp-backup log | interface,info ether2 link down |
| 14.286 | switch1 log | interface,info ether4 link down |
| 23.852 | state | Take down the backup's first cable pass |
| 23.852 | step | Restore the backup's first cable |
| 23.872 | cable | vrrp-backup:eth1 set up |
| 23.872 | cable | vrrp-backup:eth1 up at both ends |
| 24.288 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.848 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 33.941 | state | Restore the backup's first cable pass |
| 33.941 | step | After the cable returns |
| 41.998 | switch1:eth2 ingress #9 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 87.054 | switch1:eth2 ingress #12 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 132.109 | switch1:eth2 ingress #17 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 153.941 | step | Final observation |
| 177.165 | switch1:eth2 ingress #20 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 183.942 | state | bridge host-entry sampling stopped |
| 183.942 | state | VRRP sampling stopped |
| 183.942 | steps | last step ended |
| 184.827 | state | check after the steps: pass |
| 184.827 | state | All three CHRs run the selected RouterOS build. pass |
| 184.827 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| 184.827 | state | Both members of each LACP bond can collect and distribute. pass |
| 184.827 | state | The primary owns the VRRP address and the backup is ready. pass |
| 184.827 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| 184.827 | streams | measurement ended; captures wait for final replies |
| 185.354 | stopped | captures and streams stopped |
| 185.381 | switch1 log | script,info networka backup-member-loss end |
| 185.412 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.436 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.438 | switch log | marker 'networka backup-member-loss end' written on switch1, vrrp-backup, vrrp-primary |
