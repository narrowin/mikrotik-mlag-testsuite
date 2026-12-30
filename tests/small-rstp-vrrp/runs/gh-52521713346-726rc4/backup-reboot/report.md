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

- Uptime before dispatch was 61 s. The switch reported 5 s at +7.29298 s.
- Full lab state was pass at +15.4885 s, against a 180 s limit.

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.492389 | 13.499152 | 13.499152 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.492397 | 13.499155 | 13.499155 | pass |

## Frame counts · After the backup rejoins

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 40.495047 | 159.499729 | 159.499729 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 40.495058 | 159.499733 | 159.499733 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 160.499667 | 189.50038 | 189.50038 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 160.499659 | 189.500376 | 189.500376 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 924 frames (462 from 52:54:00:cb:78:01, 462 from 52:54:00:dc:8f:01), most in 10 s: 56, from -8e-05 s (before the quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 924 frames (462 from 52:54:00:cb:78:01, 462 from 52:54:00:dc:8f:01), most in 10 s: 56, from -7.6e-05 s (before the quiet window), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 371 samples across 4 steps, longest interval 0.50496 s.
- switch2 · 372 samples across 4 steps, longest interval 0.502626 s.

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

- vrrp-primary · 380 samples, 0 unreachable, longest interval 0.501386 s.
- vrrp-backup · 368 samples, 2 unreachable, longest interval 5.49998 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 380 samples, 0 unreachable, longest interval 0.500147 s.
- switch2 · 380 samples, 0 unreachable, longest interval 0.500594 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the VRRP backup**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.324 | 3.676 | 124 | 91 |
| switch1 | ether2 | -0.324 | 3.676 | 33 | 23 |
| switch1 | ether3 | -0.324 | 3.676 | 17 | 46 |
| switch1 | ether4 | -0.324 | 3.676 | 20 | 8 |
| switch1 | ether5 | -0.324 | 3.676 | 52 | 6 |
| switch1 | ether6 | -0.324 | 3.676 | 41 | 36 |
| switch1 | ether7 | -0.324 | 3.676 | 41 | 36 |
| switch1 | bond-vrrp-backup | -0.324 | 3.676 | 20 | 8 |
| switch1 | bond-vrrp-primary | -0.324 | 3.676 | 17 | 46 |
| switch1 | host3 | -0.324 | 3.676 | 52 | 6 |
| switch1 | host4 | -0.324 | 3.676 | 41 | 36 |
| switch1 | host5 | -0.324 | 3.676 | 41 | 36 |
| switch1 | lo | -0.324 | 3.676 | 1 | 1 |
| switch1 | mgmt | -0.324 | 3.676 | 126 | 93 |
| switch2 | ether1 | -0.324 | 3.676 | 110 | 79 |
| switch2 | ether2 | -0.324 | 3.676 | 29 | 34 |
| switch2 | ether3 | -0.324 | 3.676 | 48 | 12 |
| switch2 | ether4 | -0.324 | 3.676 | 16 | 8 |
| switch2 | ether5 | -0.324 | 3.676 | 19 | 40 |
| switch2 | ether6 | -0.324 | 3.676 | 45 | 40 |
| switch2 | ether7 | -0.324 | 3.676 | 45 | 40 |
| switch2 | bond-vrrp-backup | -0.324 | 3.676 | 16 | 8 |
| switch2 | bond-vrrp-primary | -0.324 | 3.676 | 48 | 12 |
| switch2 | bridge | -0.324 | 3.676 | 0 | 3 |
| switch2 | host3 | -0.324 | 3.676 | 19 | 40 |
| switch2 | host4 | -0.324 | 3.676 | 45 | 40 |
| switch2 | host5 | -0.324 | 3.676 | 45 | 40 |
| switch2 | lo | -0.324 | 3.676 | 1 | 1 |
| switch2 | mgmt | -0.324 | 3.676 | 112 | 80 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.676 | 13.676 | 281 | 208 |
| switch1 | ether2 | 3.676 | 13.676 | 35 | 26 |
| switch1 | ether3 | 3.676 | 13.676 | 12 | 116 |
| switch1 | ether4 | 3.676 | 13.676 | 22 | 9 |
| switch1 | ether5 | 3.676 | 13.676 | 116 | 10 |
| switch1 | ether6 | 3.676 | 13.676 | 107 | 107 |
| switch1 | ether7 | 3.676 | 13.676 | 107 | 107 |
| switch1 | bond-vrrp-backup | 3.676 | 13.676 | 22 | 9 |
| switch1 | bond-vrrp-primary | 3.676 | 13.676 | 12 | 116 |
| switch1 | bridge | 3.676 | 13.676 | 0 | 3 |
| switch1 | host3 | 3.676 | 13.676 | 116 | 10 |
| switch1 | host4 | 3.676 | 13.676 | 107 | 107 |
| switch1 | host5 | 3.676 | 13.676 | 107 | 107 |
| switch1 | mgmt | 3.676 | 13.676 | 281 | 207 |
| switch2 | ether1 | 3.676 | 13.676 | 288 | 213 |
| switch2 | ether2 | 3.676 | 13.676 | 24 | 37 |
| switch2 | ether3 | 3.676 | 13.676 | 108 | 9 |
| switch2 | ether4 | 3.676 | 13.676 | 11 | 10 |
| switch2 | ether5 | 3.676 | 13.676 | 9 | 106 |
| switch2 | ether6 | 3.676 | 13.676 | 105 | 106 |
| switch2 | ether7 | 3.676 | 13.676 | 105 | 106 |
| switch2 | bond-vrrp-backup | 3.676 | 13.676 | 11 | 10 |
| switch2 | bond-vrrp-primary | 3.676 | 13.676 | 108 | 9 |
| switch2 | host3 | 3.676 | 13.676 | 9 | 106 |
| switch2 | host4 | 3.676 | 13.676 | 105 | 106 |
| switch2 | host5 | 3.676 | 13.676 | 105 | 106 |
| switch2 | mgmt | 3.676 | 13.676 | 288 | 213 |

**Reboot the VRRP backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.676 | 39.176 | 793 | 596 |
| switch1 | ether2 | 13.676 | 39.176 | 99 | 73 |
| switch1 | ether3 | 13.676 | 39.176 | 32 | 295 |
| switch1 | ether4 | 13.676 | 39.176 | 54 | 32 |
| switch1 | ether5 | 13.676 | 39.176 | 300 | 26 |
| switch1 | ether6 | 13.676 | 39.176 | 268 | 265 |
| switch1 | ether7 | 13.676 | 39.176 | 268 | 265 |
| switch1 | bond-vrrp-backup | 13.676 | 39.176 | 54 | 32 |
| switch1 | bond-vrrp-primary | 13.676 | 39.176 | 32 | 295 |
| switch1 | bridge | 13.676 | 39.176 | 0 | 3 |
| switch1 | host3 | 13.676 | 39.176 | 300 | 26 |
| switch1 | host4 | 13.676 | 39.176 | 268 | 265 |
| switch1 | host5 | 13.676 | 39.176 | 268 | 265 |
| switch1 | lo | 13.676 | 39.176 | 1 | 1 |
| switch1 | mgmt | 13.676 | 39.176 | 795 | 596 |
| switch2 | ether1 | 13.676 | 39.176 | 793 | 595 |
| switch2 | ether2 | 13.676 | 39.176 | 73 | 99 |
| switch2 | ether3 | 13.676 | 39.176 | 272 | 29 |
| switch2 | ether4 | 13.676 | 39.176 | 36 | 28 |
| switch2 | ether5 | 13.676 | 39.176 | 37 | 264 |
| switch2 | ether6 | 13.676 | 39.176 | 268 | 264 |
| switch2 | ether7 | 13.676 | 39.176 | 268 | 264 |
| switch2 | bond-vrrp-backup | 13.676 | 39.176 | 36 | 28 |
| switch2 | bond-vrrp-primary | 13.676 | 39.176 | 272 | 29 |
| switch2 | bridge | 13.676 | 39.176 | 0 | 3 |
| switch2 | host3 | 13.676 | 39.176 | 37 | 264 |
| switch2 | host4 | 13.676 | 39.176 | 268 | 264 |
| switch2 | host5 | 13.676 | 39.176 | 268 | 264 |
| switch2 | lo | 13.676 | 39.176 | 1 | 1 |
| switch2 | mgmt | 13.676 | 39.176 | 795 | 595 |

**After the backup rejoins**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.176 | 159.176 | 3514 | 2586 |
| switch1 | ether2 | 39.176 | 159.176 | 459 | 342 |
| switch1 | ether3 | 39.176 | 159.176 | 149 | 1409 |
| switch1 | ether4 | 39.176 | 159.176 | 267 | 126 |
| switch1 | ether5 | 39.176 | 159.176 | 1436 | 121 |
| switch1 | ether6 | 39.176 | 159.176 | 1286 | 1272 |
| switch1 | ether7 | 39.176 | 159.176 | 1286 | 1272 |
| switch1 | bond-vrrp-backup | 39.176 | 159.176 | 267 | 126 |
| switch1 | bond-vrrp-primary | 39.176 | 159.176 | 149 | 1409 |
| switch1 | bridge | 39.176 | 159.176 | 0 | 12 |
| switch1 | host3 | 39.176 | 159.176 | 1436 | 121 |
| switch1 | host4 | 39.176 | 159.176 | 1286 | 1272 |
| switch1 | host5 | 39.176 | 159.176 | 1286 | 1272 |
| switch1 | lo | 39.176 | 159.176 | 4 | 4 |
| switch1 | mgmt | 39.176 | 159.176 | 3522 | 2593 |
| switch2 | ether1 | 39.176 | 159.176 | 3495 | 2569 |
| switch2 | ether2 | 39.176 | 159.176 | 342 | 460 |
| switch2 | ether3 | 39.176 | 159.176 | 1300 | 140 |
| switch2 | ether4 | 39.176 | 159.176 | 153 | 127 |
| switch2 | ether5 | 39.176 | 159.176 | 170 | 1272 |
| switch2 | ether6 | 39.176 | 159.176 | 1283 | 1269 |
| switch2 | ether7 | 39.176 | 159.176 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 39.176 | 159.176 | 153 | 127 |
| switch2 | bond-vrrp-primary | 39.176 | 159.176 | 1300 | 140 |
| switch2 | bridge | 39.176 | 159.176 | 0 | 12 |
| switch2 | host3 | 39.176 | 159.176 | 170 | 1272 |
| switch2 | host4 | 39.176 | 159.176 | 1283 | 1269 |
| switch2 | host5 | 39.176 | 159.176 | 1283 | 1269 |
| switch2 | lo | 39.176 | 159.176 | 4 | 4 |
| switch2 | mgmt | 39.176 | 159.176 | 3503 | 2575 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 159.176 | 189.176 | 882 | 650 |
| switch1 | ether2 | 159.176 | 189.176 | 113 | 84 |
| switch1 | ether3 | 159.176 | 189.176 | 36 | 352 |
| switch1 | ether4 | 159.176 | 189.176 | 66 | 32 |
| switch1 | ether5 | 159.176 | 189.176 | 358 | 29 |
| switch1 | ether6 | 159.176 | 189.176 | 320 | 316 |
| switch1 | ether7 | 159.176 | 189.176 | 320 | 316 |
| switch1 | bond-vrrp-backup | 159.176 | 189.176 | 66 | 32 |
| switch1 | bond-vrrp-primary | 159.176 | 189.176 | 36 | 352 |
| switch1 | bridge | 159.176 | 189.176 | 0 | 3 |
| switch1 | host3 | 159.176 | 189.176 | 358 | 29 |
| switch1 | host4 | 159.176 | 189.176 | 320 | 316 |
| switch1 | host5 | 159.176 | 189.176 | 320 | 316 |
| switch1 | lo | 159.176 | 189.176 | 1 | 1 |
| switch1 | mgmt | 159.176 | 189.176 | 884 | 652 |
| switch2 | ether1 | 159.176 | 189.176 | 884 | 625 |
| switch2 | ether2 | 159.176 | 189.176 | 84 | 113 |
| switch2 | ether3 | 159.176 | 189.176 | 324 | 33 |
| switch2 | ether4 | 159.176 | 189.176 | 37 | 31 |
| switch2 | ether5 | 159.176 | 189.176 | 40 | 318 |
| switch2 | ether6 | 159.176 | 189.176 | 321 | 318 |
| switch2 | ether7 | 159.176 | 189.176 | 321 | 318 |
| switch2 | bond-vrrp-backup | 159.176 | 189.176 | 37 | 31 |
| switch2 | bond-vrrp-primary | 159.176 | 189.176 | 324 | 33 |
| switch2 | bridge | 159.176 | 189.176 | 0 | 3 |
| switch2 | host3 | 159.176 | 189.176 | 40 | 318 |
| switch2 | host4 | 159.176 | 189.176 | 321 | 318 |
| switch2 | host5 | 159.176 | 189.176 | 321 | 318 |
| switch2 | lo | 159.176 | 189.176 | 1 | 1 |
| switch2 | mgmt | 159.176 | 189.176 | 886 | 627 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 949 samples, 0 unreachable, longest interval 0.204077 s.
- host5 · 949 samples, 0 unreachable, longest interval 0.202424 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.124 | 3.878 | 43 | 47 |
| host4 | eth2 | -0.124 | 3.878 | 42 | 46 |
| host5 | eth1 | -0.123 | 3.879 | 42 | 48 |
| host5 | eth2 | -0.123 | 3.879 | 42 | 46 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.878 | 13.885 | 107 | 106 |
| host4 | eth2 | 3.878 | 13.885 | 106 | 105 |
| host5 | eth1 | 3.879 | 13.887 | 107 | 106 |
| host5 | eth2 | 3.879 | 13.887 | 106 | 105 |

**Reboot the VRRP backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.885 | 39.502 | 273 | 276 |
| host4 | eth2 | 13.885 | 39.502 | 272 | 276 |
| host5 | eth1 | 13.887 | 39.501 | 273 | 276 |
| host5 | eth2 | 13.887 | 39.501 | 272 | 276 |

**After the backup rejoins**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 39.502 | 159.361 | 1269 | 1283 |
| host4 | eth2 | 39.502 | 159.361 | 1267 | 1281 |
| host5 | eth1 | 39.501 | 159.361 | 1269 | 1283 |
| host5 | eth2 | 39.501 | 159.361 | 1267 | 1281 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 159.361 | 189.377 | 318 | 321 |
| host4 | eth2 | 159.361 | 189.377 | 318 | 321 |
| host5 | eth1 | 159.361 | 189.376 | 318 | 321 |
| host5 | eth2 | 159.361 | 189.376 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.322 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.723 | state | lab state before the test, try 1: pass |
| -0.686 | switch1 log | script,info networka backup-reboot start |
| -0.649 | switch2 log | script,info networka backup-reboot start |
| -0.619 | vrrp-backup log | script,info networka backup-reboot start |
| -0.588 | vrrp-primary log | script,info networka backup-reboot start |
| -0.582 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.325 | state | check before the steps: pass |
| -0.325 | state | All four CHRs run the selected RouterOS build. pass |
| -0.325 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.325 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.325 | state | Both peers use the selected fallback setting. pass |
| -0.325 | state | The two router bonds can collect and distribute on both members. pass |
| -0.325 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.325 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.325 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.325 | state | watching MLAG state on switch1, switch2 |
| -0.325 | state | watching host bonds on host4, host5 |
| -0.324 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.324 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.324 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.324 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:78:05 |
| -0.324 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:78:05 |
| -0.323 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:78:06 |
| -0.323 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:78:06 |
| -0.322 | vrrp-primary VRRP | master (read ended at -0.297 s) |
| -0.322 | vrrp-backup VRRP | backup (read ended at -0.278 s) |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host4:bond0 |
| -0.061 | capture | started at host4:eth1 |
| -0.061 | capture | started at host4:eth2 |
| -0.061 | capture | started at host5:bond0 |
| -0.061 | capture | started at host5:eth1 |
| -0.061 | capture | started at host5:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.978 | quiet window | clean |
| 3.979 | state | watching bridge host entries on switch1, switch2 |
| 3.979 | step | Steady traffic |
| 3.979 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.983 s) |
| 4.479 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.483 s) |
| 13.980 | step | Reboot the VRRP backup |
| 14.050 | reboot | dispatching the reboot to vrrp-backup |
| 14.094 | reboot | vrrp-backup command returned: accepted |
| 14.179 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.180 s) |
| 20.178 | vrrp-backup VRRP | backup (read ended at 21.386 s) |
| 20.413 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP |
| 20.413 | vrrp-backup log | interface,info lo link up |
| 20.413 | vrrp-backup log | interface,info mgmt link up |
| 20.413 | vrrp-backup log | interface,info uplink link up |
| 22.956 | recovery | full lab state after reboot of vrrp-backup: fail |
| 29.539 | recovery | full lab state after reboot of vrrp-backup: pass |
| 39.539 | step | After the backup rejoins |
| 159.539 | step | Final observation |
| 189.540 | state | bridge host-entry sampling stopped |
| 189.540 | state | MLAG-state sampling stopped |
| 189.540 | state | host-bond sampling stopped |
| 189.540 | state | VRRP sampling stopped |
| 189.541 | steps | last step ended |
| 190.430 | state | check after the steps: pass |
| 190.430 | state | All four CHRs run the selected RouterOS build. pass |
| 190.430 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 190.430 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 190.430 | state | Both peers use the selected fallback setting. pass |
| 190.430 | state | The two router bonds can collect and distribute on both members. pass |
| 190.430 | state | Both bond members of all three hosts can collect and distribute. pass |
| 190.430 | state | The primary owns the VRRP address and the backup is ready. pass |
| 190.430 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 190.430 | streams | measurement ended; captures wait for final replies |
| 190.946 | stopped | captures and streams stopped |
| 190.970 | switch1 log | script,info networka backup-reboot end |
| 191.017 | switch2 log | script,info networka backup-reboot end |
| 191.044 | vrrp-backup log | script,info networka backup-reboot end |
| 191.070 | vrrp-primary log | script,info networka backup-reboot end |
| 191.077 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
