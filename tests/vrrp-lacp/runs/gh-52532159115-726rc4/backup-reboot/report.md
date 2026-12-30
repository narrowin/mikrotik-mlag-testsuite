# FAIL — backup-reboot

Reboot the VRRP backup and measure virtual MAC placement and traffic across local LACP bonds.

- Step Reboot the VRRP backup is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | 1 at one ping every 100 ms | 0 to 0.207029 s | fail |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the backup rejoins | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the backup rejoins | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of vrrp-backup

Reboot the VRRP backup · pass

- Uptime before dispatch was 65 s. The switch reported 5 s at +8.33128 s.
- Full lab state was pass at +20.5679 s, against a 180 s limit.

## Bridge host entries

**pass**
- switch1 · 382 samples across 4 steps, longest interval 0.50024 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the VRRP backup | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | After the backup rejoins | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 190 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 8, MNDP 14 |
| switch1:eth3 | 00:00:5e:00:01:14 | ICMPv6 1, VRRP 1 |
| switch1:eth4 | 00:00:5e:00:01:14 | ARP 2 |
| switch1:eth5 | 00:00:5e:00:01:14 | 0 |
| switch1:eth6 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.620839 | switch1:eth1 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.621914 | switch1:eth1 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.623066 | switch1:eth1 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.624216 | switch1:eth1 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.625358 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.625704 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.626808 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.626999 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.628204 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.629280 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.630411 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.630799 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.631978 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.633189 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.634322 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.635459 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.636654 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.636874 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.638071 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.639267 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.909390 | switch1:eth2 | 4 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 30.375859 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ea419814d54aecb7 |
| 30.375880 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | cf5202ffe75b4cf8 |
| 30.375900 | switch1:eth1 | 33 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 30.375918 | switch1:eth1 | 34 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e1:34:00 | 3b8a7c1b41cb8505 |
| 30.542172 | switch1:eth3 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 30.542259 | switch1:eth4 | 1 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 30.571130 | switch1:eth3 | 2 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 35.548370 | switch1:eth4 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 47.973331 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 52.378739 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ef80ba346c350740 |
| 52.378798 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 491e28975d69f360 |
| 60.378860 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1d04ede5129a6bd3 |
| 60.378882 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | b0165b044e79e4cb |
| 60.378897 | switch1:eth1 | 65 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 60.378912 | switch1:eth1 | 66 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e1:34:00 | 3b8a7c1b41cb8505 |
| 72.037364 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 90.379286 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | f45f379fee316b91 |
| 90.379303 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | b1323d85aa08eb5f |
| 90.379324 | switch1:eth1 | 97 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 90.379339 | switch1:eth1 | 98 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e1:34:00 | 3b8a7c1b41cb8505 |
| 96.101399 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 120.165406 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 120.377425 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | b06cec447a3c68d2 |
| 120.377444 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | a273e96af5524078 |
| 120.377459 | switch1:eth1 | 129 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 120.377476 | switch1:eth1 | 130 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e1:34:00 | 3b8a7c1b41cb8505 |
| 144.229297 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 150.372722 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 9d277270b37923b5 |
| 150.372743 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 42d39da9d2c122ec |
| 150.372757 | switch1:eth1 | 161 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 150.372773 | switch1:eth1 | 162 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e1:34:00 | 3b8a7c1b41cb8505 |
| 168.294138 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 180.370632 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5301f81827818556 |
| 180.370664 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 505f579090ca7b31 |
| 180.370682 | switch1:eth1 | 193 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 180.370697 | switch1:eth1 | 194 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:e1:34:00 | 3b8a7c1b41cb8505 |
| 192.357578 | switch1:eth2 | 25 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 390 samples, 0 unreachable, longest interval 0.503147 s.
- vrrp-backup · 376 samples, 2 unreachable, longest interval 5.5 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.594 | test | backup-reboot started in lab vrrp-lacp |
| -6.005 | state | lab state before the test, try 1: fail |
| -0.738 | state | lab state before the test, try 2: pass |
| -0.694 | switch1 log | script,info networka backup-reboot start |
| -0.650 | vrrp-backup log | script,info networka backup-reboot start |
| -0.613 | vrrp-primary log | script,info networka backup-reboot start |
| -0.603 | switch log | marker 'networka backup-reboot start' written on switch1, vrrp-backup, vrrp-primary |
| -0.366 | state | check before the steps: pass |
| -0.366 | state | All three CHRs run the selected RouterOS build. pass |
| -0.366 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| -0.366 | state | Both members of each LACP bond can collect and distribute. pass |
| -0.366 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.366 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| -0.365 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.365 | vrrp-backup VRRP | backup (read ended at -0.332 s) |
| -0.364 | vrrp-primary VRRP | master (read ended at -0.337 s) |
| -0.106 | capture | started at host3:bond0 |
| -0.005 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:bond0 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.747 | quiet window | clean |
| 3.747 | state | watching bridge host entries on switch1 |
| 3.748 | step | Steady traffic |
| 3.748 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.752 s) |
| 13.748 | step | Reboot the VRRP backup |
| 13.833 | reboot | dispatching the reboot to vrrp-backup |
| 13.876 | reboot | vrrp-backup command returned: accepted |
| 14.135 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.137 s) |
| 20.135 | vrrp-backup VRRP | backup (read ended at 22.215 s) |
| 22.905 | recovery | full lab state after reboot of vrrp-backup: fail |
| 23.909 | switch1:eth2 ingress #4 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 28.689 | recovery | full lab state after reboot of vrrp-backup: fail |
| 30.542 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 30.542 | switch1:eth4 ingress #1 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 30.644 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 34.401 | recovery | full lab state after reboot of vrrp-backup: pass |
| 35.548 | switch1:eth4 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 35.573 | virtual-address | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 44.401 | step | After the backup rejoins |
| 47.973 | switch1:eth2 ingress #7 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 72.037 | switch1:eth2 ingress #12 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 96.101 | switch1:eth2 ingress #15 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 120.165 | switch1:eth2 ingress #16 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 144.229 | switch1:eth2 ingress #19 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 164.401 | step | Final observation |
| 168.294 | switch1:eth2 ingress #22 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 192.358 | switch1:eth2 ingress #25 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 194.402 | state | bridge host-entry sampling stopped |
| 194.403 | state | VRRP sampling stopped |
| 194.403 | steps | last step ended |
| 195.288 | state | check after the steps: pass |
| 195.288 | state | All three CHRs run the selected RouterOS build. pass |
| 195.288 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| 195.288 | state | Both members of each LACP bond can collect and distribute. pass |
| 195.288 | state | The primary owns the VRRP address and the backup is ready. pass |
| 195.288 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| 195.288 | streams | measurement ended; captures wait for final replies |
| 195.814 | stopped | captures and streams stopped |
| 195.840 | switch1 log | script,info networka backup-reboot end |
| 195.871 | vrrp-backup log | script,info networka backup-reboot end |
| 195.903 | vrrp-primary log | script,info networka backup-reboot end |
| 195.907 | switch log | marker 'networka backup-reboot end' written on switch1, vrrp-backup, vrrp-primary |
