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
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.313023 to 0.52002 s | fail |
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

- Uptime before dispatch was 64 s. The switch reported 5 s at +8.38328 s.
- Full lab state was pass at +23.2207 s, against a 180 s limit.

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.320423 | 13.322166 | 13.322166 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.320411 | 13.322159 | 13.322159 | pass |

## Frame counts · After the backup rejoins

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 48.323928 | 167.324609 | 167.324609 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 48.323927 | 167.324603 | 167.324603 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 140 | 168.324266 | 197.326912 | 197.326912 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 140 | 168.324255 | 197.326905 | 197.326905 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 952 frames (476 from 52:54:00:a3:7a:01, 476 from 52:54:00:d4:e0:01), most in 10 s: 56, from 22.3242 s (Reboot the VRRP backup), most in 1 s: 12 · pass.
- switch2:eth1 · 952 frames (476 from 52:54:00:a3:7a:01, 476 from 52:54:00:d4:e0:01), most in 10 s: 56, from 22.3242 s (Reboot the VRRP backup), most in 1 s: 12 · pass.

## Bridge host entries

**fail**
- switch1 · 386 samples across 4 steps, longest interval 0.500427 s.
- switch2 · 386 samples across 4 steps, longest interval 0.500644 s.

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

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 396 samples, 0 unreachable, longest interval 0.502584 s.
- vrrp-backup · 382 samples, 2 unreachable, longest interval 5.49999 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 396 samples, 0 unreachable, longest interval 0.500665 s.
- switch2 · 396 samples, 0 unreachable, longest interval 0.500287 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the VRRP backup**: first state other than connected: none; first unreachable sample: none; traffic back: host4-to-host5-via-switch1 no outage, host4-to-host5-via-switch2 no outage, virtual-address at 32.237 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.180 | 3.820 | 205 | 146 |
| switch1 | ether2 | -0.180 | 3.820 | 40 | 29 |
| switch1 | ether3 | -0.180 | 3.820 | 18 | 58 |
| switch1 | ether4 | -0.180 | 3.820 | 29 | 10 |
| switch1 | ether5 | -0.180 | 3.820 | 65 | 10 |
| switch1 | ether6 | -0.180 | 3.820 | 50 | 45 |
| switch1 | ether7 | -0.180 | 3.820 | 50 | 45 |
| switch1 | bond-vrrp-backup | -0.180 | 3.820 | 29 | 10 |
| switch1 | bond-vrrp-primary | -0.180 | 3.820 | 18 | 58 |
| switch1 | bridge | -0.180 | 3.820 | 0 | 3 |
| switch1 | host3 | -0.180 | 3.820 | 65 | 10 |
| switch1 | host4 | -0.180 | 3.820 | 50 | 45 |
| switch1 | host5 | -0.180 | 3.820 | 50 | 45 |
| switch1 | lo | -0.180 | 3.820 | 1 | 1 |
| switch1 | mgmt | -0.180 | 3.820 | 207 | 145 |
| switch2 | ether1 | -0.179 | 3.821 | 200 | 140 |
| switch2 | ether2 | -0.179 | 3.821 | 29 | 40 |
| switch2 | ether3 | -0.179 | 3.821 | 45 | 14 |
| switch2 | ether4 | -0.179 | 3.821 | 20 | 11 |
| switch2 | ether5 | -0.179 | 3.821 | 21 | 35 |
| switch2 | ether6 | -0.179 | 3.821 | 39 | 35 |
| switch2 | ether7 | -0.179 | 3.821 | 39 | 35 |
| switch2 | bond-vrrp-backup | -0.179 | 3.821 | 20 | 11 |
| switch2 | bond-vrrp-primary | -0.179 | 3.821 | 45 | 14 |
| switch2 | bridge | -0.179 | 3.821 | 0 | 3 |
| switch2 | host3 | -0.179 | 3.821 | 21 | 35 |
| switch2 | host4 | -0.179 | 3.821 | 39 | 35 |
| switch2 | host5 | -0.179 | 3.821 | 39 | 35 |
| switch2 | lo | -0.179 | 3.821 | 1 | 1 |
| switch2 | mgmt | -0.179 | 3.821 | 202 | 139 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.820 | 13.820 | 290 | 223 |
| switch1 | ether2 | 3.820 | 13.820 | 37 | 24 |
| switch1 | ether3 | 3.820 | 13.820 | 10 | 115 |
| switch1 | ether4 | 3.820 | 13.820 | 20 | 9 |
| switch1 | ether5 | 3.820 | 13.820 | 115 | 10 |
| switch1 | ether6 | 3.820 | 13.820 | 106 | 106 |
| switch1 | ether7 | 3.820 | 13.820 | 106 | 106 |
| switch1 | bond-vrrp-backup | 3.820 | 13.820 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.820 | 13.820 | 10 | 115 |
| switch1 | host3 | 3.820 | 13.820 | 115 | 10 |
| switch1 | host4 | 3.820 | 13.820 | 106 | 106 |
| switch1 | host5 | 3.820 | 13.820 | 106 | 106 |
| switch1 | mgmt | 3.820 | 13.820 | 290 | 222 |
| switch2 | ether1 | 3.821 | 13.821 | 281 | 209 |
| switch2 | ether2 | 3.821 | 13.821 | 24 | 37 |
| switch2 | ether3 | 3.821 | 13.821 | 106 | 9 |
| switch2 | ether4 | 3.821 | 13.821 | 10 | 9 |
| switch2 | ether5 | 3.821 | 13.821 | 9 | 105 |
| switch2 | ether6 | 3.821 | 13.821 | 105 | 105 |
| switch2 | ether7 | 3.821 | 13.821 | 105 | 105 |
| switch2 | bond-vrrp-backup | 3.821 | 13.821 | 10 | 9 |
| switch2 | bond-vrrp-primary | 3.821 | 13.821 | 106 | 9 |
| switch2 | host3 | 3.821 | 13.821 | 9 | 105 |
| switch2 | host4 | 3.821 | 13.821 | 105 | 105 |
| switch2 | host5 | 3.821 | 13.821 | 105 | 105 |
| switch2 | mgmt | 3.821 | 13.821 | 281 | 209 |

**Reboot the VRRP backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.820 | 47.320 | 1059 | 763 |
| switch1 | ether2 | 13.820 | 47.320 | 145 | 98 |
| switch1 | ether3 | 13.820 | 47.320 | 54 | 386 |
| switch1 | ether4 | 13.820 | 47.320 | 71 | 48 |
| switch1 | ether5 | 13.820 | 47.320 | 406 | 34 |
| switch1 | ether6 | 13.820 | 47.320 | 354 | 351 |
| switch1 | ether7 | 13.820 | 47.320 | 354 | 351 |
| switch1 | bond-vrrp-backup | 13.820 | 47.320 | 71 | 48 |
| switch1 | bond-vrrp-primary | 13.820 | 47.320 | 54 | 386 |
| switch1 | bridge | 13.820 | 47.320 | 0 | 3 |
| switch1 | host3 | 13.820 | 47.320 | 406 | 34 |
| switch1 | host4 | 13.820 | 47.320 | 354 | 351 |
| switch1 | host5 | 13.820 | 47.320 | 354 | 351 |
| switch1 | lo | 13.820 | 47.320 | 1 | 1 |
| switch1 | mgmt | 13.820 | 47.320 | 1062 | 763 |
| switch2 | ether1 | 13.821 | 47.321 | 1090 | 823 |
| switch2 | ether2 | 13.821 | 47.321 | 100 | 148 |
| switch2 | ether3 | 13.821 | 47.321 | 364 | 40 |
| switch2 | ether4 | 13.821 | 47.321 | 46 | 36 |
| switch2 | ether5 | 13.821 | 47.321 | 49 | 361 |
| switch2 | ether6 | 13.821 | 47.321 | 363 | 360 |
| switch2 | ether7 | 13.821 | 47.321 | 363 | 360 |
| switch2 | bond-vrrp-backup | 13.821 | 47.321 | 46 | 36 |
| switch2 | bond-vrrp-primary | 13.821 | 47.321 | 364 | 40 |
| switch2 | bridge | 13.821 | 47.321 | 0 | 3 |
| switch2 | host3 | 13.821 | 47.321 | 49 | 361 |
| switch2 | host4 | 13.821 | 47.321 | 363 | 360 |
| switch2 | host5 | 13.821 | 47.321 | 363 | 360 |
| switch2 | lo | 13.821 | 47.321 | 1 | 1 |
| switch2 | mgmt | 13.821 | 47.321 | 1092 | 822 |

**After the backup rejoins**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.320 | 167.320 | 3532 | 2616 |
| switch1 | ether2 | 47.320 | 167.320 | 459 | 342 |
| switch1 | ether3 | 47.320 | 167.320 | 147 | 1410 |
| switch1 | ether4 | 47.320 | 167.320 | 267 | 126 |
| switch1 | ether5 | 47.320 | 167.320 | 1435 | 120 |
| switch1 | ether6 | 47.320 | 167.320 | 1284 | 1270 |
| switch1 | ether7 | 47.320 | 167.320 | 1284 | 1270 |
| switch1 | bond-vrrp-backup | 47.320 | 167.320 | 267 | 126 |
| switch1 | bond-vrrp-primary | 47.320 | 167.320 | 147 | 1410 |
| switch1 | bridge | 47.320 | 167.320 | 0 | 12 |
| switch1 | host3 | 47.320 | 167.320 | 1435 | 120 |
| switch1 | host4 | 47.320 | 167.320 | 1284 | 1270 |
| switch1 | host5 | 47.320 | 167.320 | 1284 | 1270 |
| switch1 | lo | 47.320 | 167.320 | 4 | 4 |
| switch1 | mgmt | 47.320 | 167.320 | 3539 | 2623 |
| switch2 | ether1 | 47.321 | 167.321 | 3544 | 2625 |
| switch2 | ether2 | 47.321 | 167.321 | 342 | 459 |
| switch2 | ether3 | 47.321 | 167.321 | 1301 | 141 |
| switch2 | ether4 | 47.321 | 167.321 | 153 | 127 |
| switch2 | ether5 | 47.321 | 167.321 | 171 | 1273 |
| switch2 | ether6 | 47.321 | 167.321 | 1283 | 1269 |
| switch2 | ether7 | 47.321 | 167.321 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 47.321 | 167.321 | 153 | 127 |
| switch2 | bond-vrrp-primary | 47.321 | 167.321 | 1301 | 141 |
| switch2 | bridge | 47.321 | 167.321 | 0 | 12 |
| switch2 | host3 | 47.321 | 167.321 | 171 | 1273 |
| switch2 | host4 | 47.321 | 167.321 | 1283 | 1269 |
| switch2 | host5 | 47.321 | 167.321 | 1283 | 1269 |
| switch2 | lo | 47.321 | 167.321 | 4 | 4 |
| switch2 | mgmt | 47.321 | 167.321 | 3552 | 2632 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 167.320 | 197.320 | 885 | 639 |
| switch1 | ether2 | 167.320 | 197.320 | 111 | 82 |
| switch1 | ether3 | 167.320 | 197.320 | 37 | 353 |
| switch1 | ether4 | 167.320 | 197.320 | 67 | 31 |
| switch1 | ether5 | 167.320 | 197.320 | 358 | 30 |
| switch1 | ether6 | 167.320 | 197.320 | 321 | 318 |
| switch1 | ether7 | 167.320 | 197.320 | 321 | 318 |
| switch1 | bond-vrrp-backup | 167.320 | 197.320 | 67 | 31 |
| switch1 | bond-vrrp-primary | 167.320 | 197.320 | 37 | 353 |
| switch1 | bridge | 167.320 | 197.320 | 0 | 3 |
| switch1 | host3 | 167.320 | 197.320 | 358 | 30 |
| switch1 | host4 | 167.320 | 197.320 | 321 | 318 |
| switch1 | host5 | 167.320 | 197.320 | 321 | 318 |
| switch1 | lo | 167.320 | 197.320 | 1 | 1 |
| switch1 | mgmt | 167.320 | 197.320 | 887 | 641 |
| switch2 | ether1 | 167.321 | 197.321 | 883 | 647 |
| switch2 | ether2 | 167.321 | 197.321 | 82 | 111 |
| switch2 | ether3 | 167.321 | 197.321 | 325 | 35 |
| switch2 | ether4 | 167.321 | 197.321 | 38 | 31 |
| switch2 | ether5 | 167.321 | 197.321 | 41 | 318 |
| switch2 | ether6 | 167.321 | 197.321 | 320 | 317 |
| switch2 | ether7 | 167.321 | 197.321 | 320 | 317 |
| switch2 | bond-vrrp-backup | 167.321 | 197.321 | 38 | 31 |
| switch2 | bond-vrrp-primary | 167.321 | 197.321 | 325 | 35 |
| switch2 | bridge | 167.321 | 197.321 | 0 | 3 |
| switch2 | host3 | 167.321 | 197.321 | 41 | 318 |
| switch2 | host4 | 167.321 | 197.321 | 320 | 317 |
| switch2 | host5 | 167.321 | 197.321 | 320 | 317 |
| switch2 | lo | 167.321 | 197.321 | 1 | 1 |
| switch2 | mgmt | 167.321 | 197.321 | 885 | 649 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 988 samples, 0 unreachable, longest interval 0.243625 s.
- host5 · 988 samples, 0 unreachable, longest interval 0.242848 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.179 | 4.023 | 44 | 49 |
| host4 | eth2 | -0.179 | 4.023 | 44 | 49 |
| host5 | eth1 | -0.178 | 4.024 | 44 | 49 |
| host5 | eth2 | -0.178 | 4.024 | 44 | 49 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.023 | 14.029 | 107 | 106 |
| host4 | eth2 | 4.023 | 14.029 | 106 | 105 |
| host5 | eth1 | 4.024 | 14.029 | 107 | 106 |
| host5 | eth2 | 4.024 | 14.029 | 106 | 105 |

**Reboot the VRRP backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.029 | 47.249 | 352 | 355 |
| host4 | eth2 | 14.029 | 47.249 | 351 | 354 |
| host5 | eth1 | 14.029 | 47.249 | 352 | 355 |
| host5 | eth2 | 14.029 | 47.249 | 351 | 354 |

**After the backup rejoins**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 47.249 | 167.355 | 1272 | 1287 |
| host4 | eth2 | 47.249 | 167.355 | 1270 | 1285 |
| host5 | eth1 | 47.249 | 167.354 | 1272 | 1287 |
| host5 | eth2 | 47.249 | 167.354 | 1270 | 1285 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 167.355 | 197.370 | 318 | 321 |
| host4 | eth2 | 167.355 | 197.370 | 318 | 321 |
| host5 | eth1 | 167.354 | 197.369 | 318 | 321 |
| host5 | eth2 | 167.354 | 197.369 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.274 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.594 | state | lab state before the test, try 1: pass |
| -0.560 | switch1 log | script,info networka backup-reboot start |
| -0.515 | switch2 log | script,info networka backup-reboot start |
| -0.480 | vrrp-backup log | script,info networka backup-reboot start |
| -0.437 | vrrp-primary log | script,info networka backup-reboot start |
| -0.432 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.181 | state | check before the steps: pass |
| -0.181 | state | All four CHRs run the selected RouterOS build. pass |
| -0.181 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.181 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.181 | state | Both peers use the selected fallback setting. pass |
| -0.181 | state | The two router bonds can collect and distribute on both members. pass |
| -0.181 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.181 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.181 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.180 | state | watching MLAG state on switch1, switch2 |
| -0.180 | state | watching host bonds on host4, host5 |
| -0.180 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.180 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.179 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.179 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a3:7a:05 |
| -0.179 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a3:7a:05 |
| -0.178 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a3:7a:06 |
| -0.178 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a3:7a:06 |
| -0.176 | vrrp-primary VRRP | master (read ended at -0.151 s) |
| -0.176 | vrrp-backup VRRP | backup (read ended at -0.128 s) |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host4:bond0 |
| -0.062 | capture | started at host4:eth1 |
| -0.062 | capture | started at host4:eth2 |
| -0.062 | capture | started at host5:bond0 |
| -0.062 | capture | started at host5:eth1 |
| -0.062 | capture | started at host5:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch2:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.095 | quiet window | clean |
| 4.096 | state | watching bridge host entries on switch1, switch2 |
| 4.097 | step | Steady traffic |
| 4.596 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.602 s) |
| 4.597 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.601 s) |
| 14.097 | step | Reboot the VRRP backup |
| 14.191 | reboot | dispatching the reboot to vrrp-backup |
| 14.234 | reboot | vrrp-backup command returned: accepted |
| 14.324 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.326 s) |
| 20.324 | vrrp-backup VRRP | backup (read ended at 22.617 s) |
| 24.166 | recovery | full lab state after reboot of vrrp-backup: fail |
| 26.824 | vrrp-backup VRRP | master (read ended at 26.857 s) |
| 26.836 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 30.247 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 30.324 | vrrp-backup VRRP | backup (read ended at 30.368 s) |
| 30.814 | recovery | full lab state after reboot of vrrp-backup: fail |
| 31.924 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source; lost requests seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4; lost replies seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4 |
| 32.102 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 32.107 s) |
| 32.103 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 32.107 s) |
| 32.602 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.607 s) |
| 32.603 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.608 s) |
| 37.412 | recovery | full lab state after reboot of vrrp-backup: pass |
| 47.412 | step | After the backup rejoins |
| 167.412 | step | Final observation |
| 197.413 | state | bridge host-entry sampling stopped |
| 197.414 | state | MLAG-state sampling stopped |
| 197.435 | state | host-bond sampling stopped |
| 197.435 | state | VRRP sampling stopped |
| 197.435 | steps | last step ended |
| 198.314 | state | check after the steps: pass |
| 198.314 | state | All four CHRs run the selected RouterOS build. pass |
| 198.314 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 198.314 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 198.314 | state | Both peers use the selected fallback setting. pass |
| 198.314 | state | The two router bonds can collect and distribute on both members. pass |
| 198.314 | state | Both bond members of all three hosts can collect and distribute. pass |
| 198.314 | state | The primary owns the VRRP address and the backup is ready. pass |
| 198.314 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 198.314 | streams | measurement ended; captures wait for final replies |
| 198.825 | stopped | captures and streams stopped |
| 198.845 | switch1 log | script,info networka backup-reboot end |
| 198.880 | switch2 log | script,info networka backup-reboot end |
| 198.903 | vrrp-backup log | script,info networka backup-reboot end |
| 198.934 | vrrp-primary log | script,info networka backup-reboot end |
| 198.939 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
