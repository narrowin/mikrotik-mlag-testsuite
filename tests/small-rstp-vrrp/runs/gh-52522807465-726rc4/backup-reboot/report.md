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

- Uptime before dispatch was 59 s. The switch reported 4 s at +7.1535 s.
- Full lab state was pass at +15.3012 s, against a 180 s limit.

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.764757 | 13.765972 | 13.765972 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.764764 | 13.765975 | 13.765975 | pass |

## Frame counts · After the backup rejoins

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 570 | 39.759451 | 158.770788 | 158.770788 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 570 | 39.759455 | 158.770785 | 158.770785 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 140 | 159.760302 | 188.765088 | 188.765088 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 140 | 159.760295 | 188.765086 | 188.765086 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 906 frames (453 from 52:54:00:4f:11:01, 453 from 52:54:00:9d:17:01), most in 10 s: 54, from 0.763509 s (quiet window), most in 1 s: 16 · pass.
- switch2:eth1 · 906 frames (453 from 52:54:00:4f:11:01, 453 from 52:54:00:9d:17:01), most in 10 s: 54, from 0.763517 s (quiet window), most in 1 s: 16 · pass.

## Bridge host entries

**pass**
- switch1 · 370 samples across 4 steps, longest interval 0.50041 s.
- switch2 · 370 samples across 4 steps, longest interval 0.500429 s.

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

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 379 samples, 0 unreachable, longest interval 0.501766 s.
- vrrp-backup · 369 samples, 2 unreachable, longest interval 5.49993 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500991 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.500455 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the VRRP backup**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.170 | 3.830 | 140 | 98 |
| switch1 | ether2 | -0.170 | 3.830 | 36 | 27 |
| switch1 | ether3 | -0.170 | 3.830 | 19 | 56 |
| switch1 | ether4 | -0.170 | 3.830 | 24 | 8 |
| switch1 | ether5 | -0.170 | 3.830 | 62 | 7 |
| switch1 | ether6 | -0.170 | 3.830 | 46 | 41 |
| switch1 | ether7 | -0.170 | 3.830 | 46 | 41 |
| switch1 | bond-vrrp-backup | -0.170 | 3.830 | 24 | 8 |
| switch1 | bond-vrrp-primary | -0.170 | 3.830 | 19 | 56 |
| switch1 | bridge | -0.170 | 3.830 | 0 | 3 |
| switch1 | host3 | -0.170 | 3.830 | 62 | 7 |
| switch1 | host4 | -0.170 | 3.830 | 46 | 41 |
| switch1 | host5 | -0.170 | 3.830 | 46 | 41 |
| switch1 | lo | -0.170 | 3.830 | 1 | 1 |
| switch1 | mgmt | -0.170 | 3.830 | 142 | 100 |
| switch2 | ether1 | -0.171 | 3.829 | 92 | 72 |
| switch2 | ether2 | -0.171 | 3.829 | 27 | 34 |
| switch2 | ether3 | -0.171 | 3.829 | 49 | 12 |
| switch2 | ether4 | -0.171 | 3.829 | 15 | 8 |
| switch2 | ether5 | -0.171 | 3.829 | 19 | 41 |
| switch2 | ether6 | -0.171 | 3.829 | 46 | 41 |
| switch2 | ether7 | -0.171 | 3.829 | 46 | 41 |
| switch2 | bond-vrrp-backup | -0.171 | 3.829 | 15 | 8 |
| switch2 | bond-vrrp-primary | -0.171 | 3.829 | 49 | 12 |
| switch2 | bridge | -0.171 | 3.829 | 0 | 3 |
| switch2 | host3 | -0.171 | 3.829 | 19 | 41 |
| switch2 | host4 | -0.171 | 3.829 | 46 | 41 |
| switch2 | host5 | -0.171 | 3.829 | 46 | 41 |
| switch2 | lo | -0.171 | 3.829 | 1 | 1 |
| switch2 | mgmt | -0.171 | 3.829 | 94 | 74 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.830 | 13.830 | 292 | 227 |
| switch1 | ether2 | 3.830 | 13.830 | 37 | 24 |
| switch1 | ether3 | 3.830 | 13.830 | 12 | 116 |
| switch1 | ether4 | 3.830 | 13.830 | 20 | 9 |
| switch1 | ether5 | 3.830 | 13.830 | 116 | 11 |
| switch1 | ether6 | 3.830 | 13.830 | 107 | 108 |
| switch1 | ether7 | 3.830 | 13.830 | 107 | 108 |
| switch1 | bond-vrrp-backup | 3.830 | 13.830 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.830 | 13.830 | 12 | 116 |
| switch1 | host3 | 3.830 | 13.830 | 116 | 11 |
| switch1 | host4 | 3.830 | 13.830 | 107 | 108 |
| switch1 | host5 | 3.830 | 13.830 | 107 | 108 |
| switch1 | mgmt | 3.830 | 13.830 | 292 | 226 |
| switch2 | ether1 | 3.829 | 13.829 | 290 | 217 |
| switch2 | ether2 | 3.829 | 13.829 | 24 | 37 |
| switch2 | ether3 | 3.829 | 13.829 | 109 | 9 |
| switch2 | ether4 | 3.829 | 13.829 | 12 | 9 |
| switch2 | ether5 | 3.829 | 13.829 | 9 | 107 |
| switch2 | ether6 | 3.829 | 13.829 | 106 | 107 |
| switch2 | ether7 | 3.829 | 13.829 | 106 | 107 |
| switch2 | bond-vrrp-backup | 3.829 | 13.829 | 12 | 9 |
| switch2 | bond-vrrp-primary | 3.829 | 13.829 | 109 | 9 |
| switch2 | host3 | 3.829 | 13.829 | 9 | 107 |
| switch2 | host4 | 3.829 | 13.829 | 106 | 107 |
| switch2 | host5 | 3.829 | 13.829 | 106 | 107 |
| switch2 | mgmt | 3.829 | 13.829 | 290 | 216 |

**Reboot the VRRP backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.830 | 38.830 | 808 | 604 |
| switch1 | ether2 | 13.830 | 38.830 | 99 | 73 |
| switch1 | ether3 | 13.830 | 38.830 | 33 | 295 |
| switch1 | ether4 | 13.830 | 38.830 | 54 | 40 |
| switch1 | ether5 | 13.830 | 38.830 | 301 | 26 |
| switch1 | ether6 | 13.830 | 38.830 | 269 | 265 |
| switch1 | ether7 | 13.830 | 38.830 | 269 | 265 |
| switch1 | bond-vrrp-backup | 13.830 | 38.830 | 54 | 40 |
| switch1 | bond-vrrp-primary | 13.830 | 38.830 | 33 | 295 |
| switch1 | bridge | 13.830 | 38.830 | 0 | 3 |
| switch1 | host3 | 13.830 | 38.830 | 301 | 26 |
| switch1 | host4 | 13.830 | 38.830 | 269 | 265 |
| switch1 | host5 | 13.830 | 38.830 | 269 | 265 |
| switch1 | lo | 13.830 | 38.830 | 1 | 1 |
| switch1 | mgmt | 13.830 | 38.830 | 810 | 604 |
| switch2 | ether1 | 13.829 | 38.829 | 801 | 608 |
| switch2 | ether2 | 13.829 | 38.829 | 73 | 99 |
| switch2 | ether3 | 13.829 | 38.829 | 272 | 29 |
| switch2 | ether4 | 13.829 | 38.829 | 33 | 28 |
| switch2 | ether5 | 13.829 | 38.829 | 37 | 264 |
| switch2 | ether6 | 13.829 | 38.829 | 268 | 264 |
| switch2 | ether7 | 13.829 | 38.829 | 268 | 264 |
| switch2 | bond-vrrp-backup | 13.829 | 38.829 | 33 | 28 |
| switch2 | bond-vrrp-primary | 13.829 | 38.829 | 272 | 29 |
| switch2 | bridge | 13.829 | 38.829 | 0 | 3 |
| switch2 | host3 | 13.829 | 38.829 | 37 | 264 |
| switch2 | host4 | 13.829 | 38.829 | 268 | 264 |
| switch2 | host5 | 13.829 | 38.829 | 268 | 264 |
| switch2 | lo | 13.829 | 38.829 | 1 | 1 |
| switch2 | mgmt | 13.829 | 38.829 | 803 | 608 |

**After the backup rejoins**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.830 | 158.830 | 3555 | 2624 |
| switch1 | ether2 | 38.830 | 158.830 | 455 | 339 |
| switch1 | ether3 | 38.830 | 158.830 | 147 | 1409 |
| switch1 | ether4 | 38.830 | 158.830 | 266 | 126 |
| switch1 | ether5 | 38.830 | 158.830 | 1434 | 120 |
| switch1 | ether6 | 38.830 | 158.830 | 1285 | 1271 |
| switch1 | ether7 | 38.830 | 158.830 | 1285 | 1271 |
| switch1 | bond-vrrp-backup | 38.830 | 158.830 | 266 | 126 |
| switch1 | bond-vrrp-primary | 38.830 | 158.830 | 147 | 1409 |
| switch1 | bridge | 38.830 | 158.830 | 0 | 12 |
| switch1 | host3 | 38.830 | 158.830 | 1434 | 120 |
| switch1 | host4 | 38.830 | 158.830 | 1285 | 1271 |
| switch1 | host5 | 38.830 | 158.830 | 1285 | 1271 |
| switch1 | lo | 38.830 | 158.830 | 4 | 4 |
| switch1 | mgmt | 38.830 | 158.830 | 3563 | 2631 |
| switch2 | ether1 | 38.829 | 158.829 | 3537 | 2605 |
| switch2 | ether2 | 38.829 | 158.829 | 339 | 455 |
| switch2 | ether3 | 38.829 | 158.829 | 1300 | 140 |
| switch2 | ether4 | 38.829 | 158.829 | 153 | 127 |
| switch2 | ether5 | 38.829 | 158.829 | 170 | 1272 |
| switch2 | ether6 | 38.829 | 158.829 | 1283 | 1269 |
| switch2 | ether7 | 38.829 | 158.829 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 38.829 | 158.829 | 153 | 127 |
| switch2 | bond-vrrp-primary | 38.829 | 158.829 | 1300 | 140 |
| switch2 | bridge | 38.829 | 158.829 | 0 | 12 |
| switch2 | host3 | 38.829 | 158.829 | 170 | 1272 |
| switch2 | host4 | 38.829 | 158.829 | 1283 | 1269 |
| switch2 | host5 | 38.829 | 158.829 | 1283 | 1269 |
| switch2 | lo | 38.829 | 158.829 | 4 | 4 |
| switch2 | mgmt | 38.829 | 158.829 | 3545 | 2612 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.830 | 188.830 | 894 | 653 |
| switch1 | ether2 | 158.830 | 188.830 | 111 | 82 |
| switch1 | ether3 | 158.830 | 188.830 | 36 | 352 |
| switch1 | ether4 | 158.830 | 188.830 | 66 | 32 |
| switch1 | ether5 | 158.830 | 188.830 | 358 | 30 |
| switch1 | ether6 | 158.830 | 188.830 | 320 | 317 |
| switch1 | ether7 | 158.830 | 188.830 | 320 | 317 |
| switch1 | bond-vrrp-backup | 158.830 | 188.830 | 66 | 32 |
| switch1 | bond-vrrp-primary | 158.830 | 188.830 | 36 | 352 |
| switch1 | bridge | 158.830 | 188.830 | 0 | 3 |
| switch1 | host3 | 158.830 | 188.830 | 358 | 30 |
| switch1 | host4 | 158.830 | 188.830 | 320 | 317 |
| switch1 | host5 | 158.830 | 188.830 | 320 | 317 |
| switch1 | lo | 158.830 | 188.830 | 1 | 1 |
| switch1 | mgmt | 158.830 | 188.830 | 896 | 655 |
| switch2 | ether1 | 158.829 | 188.829 | 892 | 653 |
| switch2 | ether2 | 158.829 | 188.829 | 82 | 111 |
| switch2 | ether3 | 158.829 | 188.829 | 324 | 34 |
| switch2 | ether4 | 158.829 | 188.829 | 37 | 32 |
| switch2 | ether5 | 158.829 | 188.829 | 41 | 318 |
| switch2 | ether6 | 158.829 | 188.829 | 320 | 317 |
| switch2 | ether7 | 158.829 | 188.829 | 320 | 317 |
| switch2 | bond-vrrp-backup | 158.829 | 188.829 | 37 | 32 |
| switch2 | bond-vrrp-primary | 158.829 | 188.829 | 324 | 34 |
| switch2 | bridge | 158.829 | 188.829 | 0 | 3 |
| switch2 | host3 | 158.829 | 188.829 | 41 | 318 |
| switch2 | host4 | 158.829 | 188.829 | 320 | 317 |
| switch2 | host5 | 158.829 | 188.829 | 320 | 317 |
| switch2 | lo | 158.829 | 188.829 | 1 | 1 |
| switch2 | mgmt | 158.829 | 188.829 | 894 | 654 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 947 samples, 0 unreachable, longest interval 0.204084 s.
- host5 · 947 samples, 0 unreachable, longest interval 0.204177 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.170 | 3.832 | 42 | 47 |
| host4 | eth2 | -0.170 | 3.832 | 42 | 47 |
| host5 | eth1 | -0.170 | 3.832 | 42 | 47 |
| host5 | eth2 | -0.170 | 3.832 | 42 | 47 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.832 | 13.836 | 107 | 106 |
| host4 | eth2 | 3.832 | 13.836 | 106 | 105 |
| host5 | eth1 | 3.832 | 13.836 | 107 | 106 |
| host5 | eth2 | 3.832 | 13.836 | 106 | 105 |

**Reboot the VRRP backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.836 | 39.250 | 269 | 273 |
| host4 | eth2 | 13.836 | 39.250 | 268 | 272 |
| host5 | eth1 | 13.836 | 39.250 | 269 | 273 |
| host5 | eth2 | 13.836 | 39.250 | 268 | 272 |

**After the backup rejoins**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 39.250 | 159.103 | 1270 | 1284 |
| host4 | eth2 | 39.250 | 159.103 | 1268 | 1282 |
| host5 | eth1 | 39.250 | 159.104 | 1270 | 1284 |
| host5 | eth2 | 39.250 | 159.104 | 1268 | 1282 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 159.103 | 189.118 | 317 | 321 |
| host4 | eth2 | 159.103 | 189.118 | 317 | 320 |
| host5 | eth1 | 159.104 | 189.118 | 317 | 321 |
| host5 | eth2 | 159.104 | 189.118 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.140 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.562 | state | lab state before the test, try 1: pass |
| -0.529 | switch1 log | script,info networka backup-reboot start |
| -0.492 | switch2 log | script,info networka backup-reboot start |
| -0.458 | vrrp-backup log | script,info networka backup-reboot start |
| -0.414 | vrrp-primary log | script,info networka backup-reboot start |
| -0.412 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.171 | state | check before the steps: pass |
| -0.171 | state | All four CHRs run the selected RouterOS build. pass |
| -0.171 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.171 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.171 | state | Both peers use the selected fallback setting. pass |
| -0.171 | state | The two router bonds can collect and distribute on both members. pass |
| -0.171 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.171 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.171 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.171 | state | watching MLAG state on switch1, switch2 |
| -0.171 | state | watching host bonds on host4, host5 |
| -0.171 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.171 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.170 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.170 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4f:11:06 |
| -0.170 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4f:11:06 |
| -0.170 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4f:11:05 |
| -0.170 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4f:11:05 |
| -0.168 | vrrp-primary VRRP | master (read ended at -0.109 s) |
| -0.168 | vrrp-backup VRRP | backup (read ended at -0.136 s) |
| -0.111 | capture | started at host3:bond0 |
| -0.111 | capture | started at host4:bond0 |
| -0.111 | capture | started at host4:eth1 |
| -0.111 | capture | started at host4:eth2 |
| -0.111 | capture | started at host5:bond0 |
| -0.111 | capture | started at host5:eth1 |
| -0.111 | capture | started at host5:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.921 | quiet window | clean |
| 3.922 | state | watching bridge host entries on switch1, switch2 |
| 3.922 | step | Steady traffic |
| 4.422 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.425 s) |
| 4.422 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.425 s) |
| 13.923 | step | Reboot the VRRP backup |
| 13.990 | reboot | dispatching the reboot to vrrp-backup |
| 14.034 | reboot | vrrp-backup command returned: accepted |
| 14.332 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.333 s) |
| 20.154 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP |
| 20.154 | vrrp-backup log | interface,info lo link up |
| 20.154 | vrrp-backup log | interface,info mgmt link up |
| 20.154 | vrrp-backup log | interface,info uplink link up |
| 20.332 | vrrp-backup VRRP | backup (read ended at 20.547 s) |
| 22.707 | recovery | full lab state after reboot of vrrp-backup: fail |
| 29.292 | recovery | full lab state after reboot of vrrp-backup: pass |
| 39.292 | step | After the backup rejoins |
| 159.292 | step | Final observation |
| 189.293 | state | bridge host-entry sampling stopped |
| 189.293 | state | MLAG-state sampling stopped |
| 189.293 | state | host-bond sampling stopped |
| 189.293 | state | VRRP sampling stopped |
| 189.294 | steps | last step ended |
| 190.156 | state | check after the steps: pass |
| 190.156 | state | All four CHRs run the selected RouterOS build. pass |
| 190.156 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 190.156 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 190.156 | state | Both peers use the selected fallback setting. pass |
| 190.156 | state | The two router bonds can collect and distribute on both members. pass |
| 190.156 | state | Both bond members of all three hosts can collect and distribute. pass |
| 190.156 | state | The primary owns the VRRP address and the backup is ready. pass |
| 190.156 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 190.156 | streams | measurement ended; captures wait for final replies |
| 190.668 | stopped | captures and streams stopped |
| 190.702 | switch1 log | script,info networka backup-reboot end |
| 190.734 | switch2 log | script,info networka backup-reboot end |
| 190.768 | vrrp-backup log | script,info networka backup-reboot end |
| 190.805 | vrrp-primary log | script,info networka backup-reboot end |
| 190.812 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
