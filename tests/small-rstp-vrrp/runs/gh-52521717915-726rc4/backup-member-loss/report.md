# FAIL — backup-member-loss

Withdraw and restore the VRRP backup's member to switch1 while comparing the virtual address and independent host traffic.

- Step Restore the backup's cable to switch1 is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from bond-vrrp-primary. switch2 learned 00:00:5e:00:01:14 away from bond-vrrp-primary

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
| Restore the backup's cable to switch1 | host3:bond0 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.311032 to 0.520024 s | fail |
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
| switch1:eth1 | eth.type == 0x88b5 | 44 | 4.420486 | 13.431057 | 13.431057 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 44 | 4.420496 | 13.431065 | 13.431065 | pass |

## Frame counts · After the cable returns

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 570 | 34.340348 | 153.461201 | 153.461201 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 570 | 34.340359 | 153.461208 | 153.461208 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 136 | 154.430313 | 183.460642 | 183.460642 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 136 | 154.430324 | 183.460647 | 183.460647 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 884 frames (442 from 52:54:00:af:49:01, 442 from 52:54:00:b6:0d:01), most in 10 s: 60, from 22.4207 s (Withdraw the backup's cable to switch1), most in 1 s: 12 · pass.
- switch2:eth1 · 884 frames (442 from 52:54:00:af:49:01, 442 from 52:54:00:b6:0d:01), most in 10 s: 60, from 22.4207 s (Withdraw the backup's cable to switch1), most in 1 s: 12 · pass.

## Bridge host entries

**fail**
- switch1 · 359 samples across 5 steps, longest interval 0.500227 s.
- switch2 · 359 samples across 5 steps, longest interval 0.50091 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Withdraw the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Restore the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 4 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Withdraw the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Restore the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 4 | 0 | 2 |
| switch2 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 369 samples, 0 unreachable, longest interval 0.50241 s.
- vrrp-backup · 369 samples, 0 unreachable, longest interval 0.502188 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 369 samples, 0 unreachable, longest interval 0.500506 s.
- switch2 · 369 samples, 0 unreachable, longest interval 0.500251 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.174 | 3.827 | 145 | 109 |
| switch1 | ether2 | -0.174 | 3.827 | 53 | 38 |
| switch1 | ether3 | -0.174 | 3.827 | 23 | 68 |
| switch1 | ether4 | -0.174 | 3.827 | 40 | 11 |
| switch1 | ether5 | -0.174 | 3.827 | 72 | 11 |
| switch1 | ether6 | -0.174 | 3.827 | 50 | 46 |
| switch1 | ether7 | -0.174 | 3.827 | 50 | 46 |
| switch1 | bond-vrrp-backup | -0.174 | 3.827 | 40 | 11 |
| switch1 | bond-vrrp-primary | -0.174 | 3.827 | 23 | 68 |
| switch1 | bridge | -0.174 | 3.827 | 0 | 3 |
| switch1 | host3 | -0.174 | 3.827 | 72 | 11 |
| switch1 | host4 | -0.174 | 3.827 | 50 | 46 |
| switch1 | host5 | -0.174 | 3.827 | 50 | 46 |
| switch1 | lo | -0.174 | 3.827 | 1 | 1 |
| switch1 | mgmt | -0.174 | 3.827 | 147 | 111 |
| switch2 | ether1 | -0.173 | 3.827 | 147 | 106 |
| switch2 | ether2 | -0.173 | 3.827 | 38 | 53 |
| switch2 | ether3 | -0.173 | 3.827 | 56 | 18 |
| switch2 | ether4 | -0.173 | 3.827 | 23 | 12 |
| switch2 | ether5 | -0.173 | 3.827 | 25 | 45 |
| switch2 | ether6 | -0.173 | 3.827 | 49 | 45 |
| switch2 | ether7 | -0.173 | 3.827 | 49 | 45 |
| switch2 | bond-vrrp-backup | -0.173 | 3.827 | 23 | 12 |
| switch2 | bond-vrrp-primary | -0.173 | 3.827 | 56 | 18 |
| switch2 | bridge | -0.173 | 3.827 | 0 | 3 |
| switch2 | host3 | -0.173 | 3.827 | 25 | 45 |
| switch2 | host4 | -0.173 | 3.827 | 49 | 45 |
| switch2 | host5 | -0.173 | 3.827 | 49 | 45 |
| switch2 | lo | -0.173 | 3.827 | 1 | 1 |
| switch2 | mgmt | -0.173 | 3.827 | 150 | 108 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.827 | 13.827 | 293 | 216 |
| switch1 | ether2 | 3.827 | 13.827 | 35 | 22 |
| switch1 | ether3 | 3.827 | 13.827 | 12 | 116 |
| switch1 | ether4 | 3.827 | 13.827 | 20 | 10 |
| switch1 | ether5 | 3.827 | 13.827 | 116 | 10 |
| switch1 | ether6 | 3.827 | 13.827 | 106 | 106 |
| switch1 | ether7 | 3.827 | 13.827 | 106 | 106 |
| switch1 | bond-vrrp-backup | 3.827 | 13.827 | 20 | 10 |
| switch1 | bond-vrrp-primary | 3.827 | 13.827 | 12 | 116 |
| switch1 | host3 | 3.827 | 13.827 | 116 | 10 |
| switch1 | host4 | 3.827 | 13.827 | 106 | 106 |
| switch1 | host5 | 3.827 | 13.827 | 106 | 106 |
| switch1 | mgmt | 3.827 | 13.827 | 293 | 215 |
| switch2 | ether1 | 3.827 | 13.827 | 289 | 220 |
| switch2 | ether2 | 3.827 | 13.827 | 22 | 35 |
| switch2 | ether3 | 3.827 | 13.827 | 107 | 9 |
| switch2 | ether4 | 3.827 | 13.827 | 9 | 10 |
| switch2 | ether5 | 3.827 | 13.827 | 9 | 106 |
| switch2 | ether6 | 3.827 | 13.827 | 105 | 105 |
| switch2 | ether7 | 3.827 | 13.827 | 105 | 105 |
| switch2 | bond-vrrp-backup | 3.827 | 13.827 | 9 | 10 |
| switch2 | bond-vrrp-primary | 3.827 | 13.827 | 107 | 9 |
| switch2 | host3 | 3.827 | 13.827 | 9 | 106 |
| switch2 | host4 | 3.827 | 13.827 | 105 | 105 |
| switch2 | host5 | 3.827 | 13.827 | 105 | 105 |
| switch2 | mgmt | 3.827 | 13.827 | 288 | 219 |

**Withdraw the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.827 | 23.827 | 289 | 218 |
| switch1 | ether2 | 13.827 | 23.827 | 37 | 24 |
| switch1 | ether3 | 13.827 | 23.827 | 10 | 115 |
| switch1 | ether5 | 13.827 | 23.827 | 115 | 11 |
| switch1 | ether6 | 13.827 | 23.827 | 107 | 108 |
| switch1 | ether7 | 13.827 | 23.827 | 107 | 108 |
| switch1 | bond-vrrp-primary | 13.827 | 23.827 | 10 | 115 |
| switch1 | host3 | 13.827 | 23.827 | 115 | 11 |
| switch1 | host4 | 13.827 | 23.827 | 107 | 108 |
| switch1 | host5 | 13.827 | 23.827 | 107 | 108 |
| switch1 | mgmt | 13.827 | 23.827 | 289 | 218 |
| switch2 | ether1 | 13.827 | 23.827 | 286 | 223 |
| switch2 | ether2 | 13.827 | 23.827 | 24 | 37 |
| switch2 | ether3 | 13.827 | 23.827 | 105 | 9 |
| switch2 | ether4 | 13.827 | 23.827 | 20 | 9 |
| switch2 | ether5 | 13.827 | 23.827 | 9 | 106 |
| switch2 | ether6 | 13.827 | 23.827 | 106 | 107 |
| switch2 | ether7 | 13.827 | 23.827 | 106 | 107 |
| switch2 | bond-vrrp-backup | 13.827 | 23.827 | 20 | 9 |
| switch2 | bond-vrrp-primary | 13.827 | 23.827 | 105 | 9 |
| switch2 | host3 | 13.827 | 23.827 | 9 | 106 |
| switch2 | host4 | 13.827 | 23.827 | 106 | 107 |
| switch2 | host5 | 13.827 | 23.827 | 106 | 107 |
| switch2 | mgmt | 13.827 | 23.827 | 286 | 223 |

**Restore the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 23.827 | 33.827 | 302 | 220 |
| switch1 | ether2 | 23.827 | 33.827 | 58 | 46 |
| switch1 | ether3 | 23.827 | 33.827 | 24 | 116 |
| switch1 | ether4 | 23.827 | 33.827 | 40 | 27 |
| switch1 | ether5 | 23.827 | 33.827 | 132 | 11 |
| switch1 | ether6 | 23.827 | 33.827 | 110 | 106 |
| switch1 | ether7 | 23.827 | 33.827 | 110 | 106 |
| switch1 | bond-vrrp-backup | 23.827 | 33.827 | 40 | 27 |
| switch1 | bond-vrrp-primary | 23.827 | 33.827 | 24 | 116 |
| switch1 | bridge | 23.827 | 33.827 | 0 | 3 |
| switch1 | host3 | 23.827 | 33.827 | 132 | 11 |
| switch1 | host4 | 23.827 | 33.827 | 110 | 106 |
| switch1 | host5 | 23.827 | 33.827 | 110 | 106 |
| switch1 | lo | 23.827 | 33.827 | 1 | 1 |
| switch1 | mgmt | 23.827 | 33.827 | 303 | 221 |
| switch2 | ether1 | 23.827 | 33.827 | 287 | 216 |
| switch2 | ether2 | 23.827 | 33.827 | 46 | 58 |
| switch2 | ether3 | 23.827 | 33.827 | 110 | 17 |
| switch2 | ether4 | 23.827 | 33.827 | 28 | 17 |
| switch2 | ether5 | 23.827 | 33.827 | 28 | 106 |
| switch2 | ether6 | 23.827 | 33.827 | 110 | 106 |
| switch2 | ether7 | 23.827 | 33.827 | 110 | 106 |
| switch2 | bond-vrrp-backup | 23.827 | 33.827 | 28 | 17 |
| switch2 | bond-vrrp-primary | 23.827 | 33.827 | 110 | 17 |
| switch2 | bridge | 23.827 | 33.827 | 0 | 3 |
| switch2 | host3 | 23.827 | 33.827 | 28 | 106 |
| switch2 | host4 | 23.827 | 33.827 | 110 | 106 |
| switch2 | host5 | 23.827 | 33.827 | 110 | 106 |
| switch2 | lo | 23.827 | 33.827 | 1 | 1 |
| switch2 | mgmt | 23.827 | 33.827 | 289 | 218 |

**After the cable returns**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.827 | 153.827 | 3483 | 2575 |
| switch1 | ether2 | 33.827 | 153.827 | 453 | 331 |
| switch1 | ether3 | 33.827 | 153.827 | 146 | 1398 |
| switch1 | ether4 | 33.827 | 153.827 | 265 | 125 |
| switch1 | ether5 | 33.827 | 153.827 | 1423 | 119 |
| switch1 | ether6 | 33.827 | 153.827 | 1274 | 1260 |
| switch1 | ether7 | 33.827 | 153.827 | 1274 | 1260 |
| switch1 | bond-vrrp-backup | 33.827 | 153.827 | 265 | 125 |
| switch1 | bond-vrrp-primary | 33.827 | 153.827 | 146 | 1398 |
| switch1 | bridge | 33.827 | 153.827 | 0 | 12 |
| switch1 | host3 | 33.827 | 153.827 | 1435 | 120 |
| switch1 | host4 | 33.827 | 153.827 | 1285 | 1271 |
| switch1 | host5 | 33.827 | 153.827 | 1285 | 1271 |
| switch1 | lo | 33.827 | 153.827 | 4 | 4 |
| switch1 | mgmt | 33.827 | 153.827 | 3522 | 2605 |
| switch2 | ether1 | 33.827 | 153.827 | 3483 | 2639 |
| switch2 | ether2 | 33.827 | 153.827 | 331 | 453 |
| switch2 | ether3 | 33.827 | 153.827 | 1288 | 135 |
| switch2 | ether4 | 33.827 | 153.827 | 148 | 124 |
| switch2 | ether5 | 33.827 | 153.827 | 163 | 1261 |
| switch2 | ether6 | 33.827 | 153.827 | 1272 | 1258 |
| switch2 | ether7 | 33.827 | 153.827 | 1272 | 1258 |
| switch2 | bond-vrrp-backup | 33.827 | 153.827 | 148 | 124 |
| switch2 | bond-vrrp-primary | 33.827 | 153.827 | 1288 | 135 |
| switch2 | bridge | 33.827 | 153.827 | 0 | 12 |
| switch2 | host3 | 33.827 | 153.827 | 163 | 1261 |
| switch2 | host4 | 33.827 | 153.827 | 1272 | 1258 |
| switch2 | host5 | 33.827 | 153.827 | 1272 | 1258 |
| switch2 | lo | 33.827 | 153.827 | 4 | 4 |
| switch2 | mgmt | 33.827 | 153.827 | 3491 | 2646 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 153.827 | 183.827 | 876 | 661 |
| switch1 | ether2 | 153.827 | 183.827 | 109 | 80 |
| switch1 | ether3 | 153.827 | 183.827 | 36 | 352 |
| switch1 | ether4 | 153.827 | 183.827 | 66 | 32 |
| switch1 | ether5 | 153.827 | 183.827 | 358 | 29 |
| switch1 | ether6 | 153.827 | 183.827 | 321 | 318 |
| switch1 | ether7 | 153.827 | 183.827 | 321 | 318 |
| switch1 | bond-vrrp-backup | 153.827 | 183.827 | 66 | 32 |
| switch1 | bond-vrrp-primary | 153.827 | 183.827 | 36 | 352 |
| switch1 | bridge | 153.827 | 183.827 | 0 | 3 |
| switch1 | host3 | 153.827 | 183.827 | 346 | 28 |
| switch1 | host4 | 153.827 | 183.827 | 310 | 307 |
| switch1 | host5 | 153.827 | 183.827 | 310 | 307 |
| switch1 | lo | 153.827 | 183.827 | 1 | 1 |
| switch1 | mgmt | 153.827 | 183.827 | 847 | 640 |
| switch2 | ether1 | 153.827 | 183.827 | 879 | 648 |
| switch2 | ether2 | 153.827 | 183.827 | 80 | 109 |
| switch2 | ether3 | 153.827 | 183.827 | 324 | 33 |
| switch2 | ether4 | 153.827 | 183.827 | 38 | 31 |
| switch2 | ether5 | 153.827 | 183.827 | 40 | 318 |
| switch2 | ether6 | 153.827 | 183.827 | 321 | 318 |
| switch2 | ether7 | 153.827 | 183.827 | 321 | 318 |
| switch2 | bond-vrrp-backup | 153.827 | 183.827 | 38 | 31 |
| switch2 | bond-vrrp-primary | 153.827 | 183.827 | 324 | 33 |
| switch2 | bridge | 153.827 | 183.827 | 0 | 3 |
| switch2 | host3 | 153.827 | 183.827 | 40 | 318 |
| switch2 | host4 | 153.827 | 183.827 | 321 | 318 |
| switch2 | host5 | 153.827 | 183.827 | 321 | 318 |
| switch2 | lo | 153.827 | 183.827 | 1 | 1 |
| switch2 | mgmt | 153.827 | 183.827 | 881 | 650 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 922 samples, 0 unreachable, longest interval 0.200429 s.
- host5 · 922 samples, 0 unreachable, longest interval 0.201538 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.173 | 3.829 | 42 | 42 |
| host4 | eth2 | -0.173 | 3.829 | 42 | 42 |
| host5 | eth1 | -0.172 | 3.829 | 42 | 42 |
| host5 | eth2 | -0.172 | 3.829 | 42 | 42 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.829 | 13.834 | 106 | 106 |
| host4 | eth2 | 3.829 | 13.834 | 105 | 105 |
| host5 | eth1 | 3.829 | 13.834 | 106 | 106 |
| host5 | eth2 | 3.829 | 13.834 | 105 | 105 |

**Withdraw the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.834 | 24.038 | 109 | 108 |
| host4 | eth2 | 13.834 | 24.038 | 108 | 107 |
| host5 | eth1 | 13.834 | 24.040 | 109 | 108 |
| host5 | eth2 | 13.834 | 24.040 | 108 | 107 |

**Restore the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 24.038 | 34.043 | 106 | 110 |
| host4 | eth2 | 24.038 | 34.043 | 106 | 110 |
| host5 | eth1 | 24.040 | 34.044 | 106 | 110 |
| host5 | eth2 | 24.040 | 34.044 | 106 | 110 |

**After the cable returns**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.043 | 154.099 | 1272 | 1286 |
| host4 | eth2 | 34.043 | 154.099 | 1270 | 1284 |
| host5 | eth1 | 34.044 | 154.100 | 1272 | 1286 |
| host5 | eth2 | 34.044 | 154.100 | 1270 | 1284 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 154.099 | 184.114 | 317 | 321 |
| host4 | eth2 | 154.099 | 184.114 | 317 | 321 |
| host5 | eth1 | 154.100 | 184.114 | 317 | 321 |
| host5 | eth2 | 154.100 | 184.114 | 317 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.468 | test | backup-member-loss started in lab small-rstp-vrrp |
| -5.836 | state | lab state before the test, try 1: fail |
| -0.560 | state | lab state before the test, try 2: pass |
| -0.519 | switch1 log | script,info networka backup-member-loss start |
| -0.495 | switch2 log | script,info networka backup-member-loss start |
| -0.452 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.419 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.417 | switch log | marker 'networka backup-member-loss start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.174 | state | check before the steps: pass |
| -0.174 | state | All four CHRs run the selected RouterOS build. pass |
| -0.174 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.174 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.174 | state | Both peers use the selected fallback setting. pass |
| -0.174 | state | The two router bonds can collect and distribute on both members. pass |
| -0.174 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.174 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.174 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.174 | state | watching MLAG state on switch1, switch2 |
| -0.174 | state | watching host bonds on host4, host5 |
| -0.174 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.174 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.173 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:af:49:05 |
| -0.173 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:af:49:05 |
| -0.172 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:af:49:06 |
| -0.172 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:af:49:06 |
| -0.171 | vrrp-primary VRRP | master (read ended at -0.143 s) |
| -0.171 | vrrp-backup VRRP | backup (read ended at -0.124 s) |
| -0.112 | capture | started at host3:bond0 |
| -0.111 | capture | started at host4:bond0 |
| -0.111 | capture | started at host4:eth1 |
| -0.111 | capture | started at host4:eth2 |
| -0.111 | capture | started at host5:bond0 |
| -0.111 | capture | started at host5:eth1 |
| -0.111 | capture | started at host5:eth2 |
| -0.111 | capture | started at switch1:eth3 |
| -0.111 | capture | started at vrrp-backup:eth1 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.972 | quiet window | clean |
| 3.972 | state | watching bridge host entries on switch1, switch2 |
| 3.973 | step | Steady traffic |
| 4.473 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.477 s) |
| 4.473 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.477 s) |
| 13.973 | step | Withdraw the backup's cable to switch1 |
| 14.006 | cable | vrrp-backup:eth1 set down |
| 14.006 | cable | vrrp-backup:eth1 down at both ends |
| 14.025 | switch1 log | interface,info bond-vrrp-backup link down |
| 14.027 | vrrp-backup log | interface,info ether2 link down |
| 14.260 | switch1 log | interface,info ether4 link down |
| 24.083 | state | Withdraw the backup's cable to switch1 pass |
| 24.084 | step | Restore the backup's cable to switch1 |
| 24.104 | cable | vrrp-backup:eth1 set up |
| 24.104 | cable | vrrp-backup:eth1 up at both ends |
| 24.145 | switch1 log | interface,info bond-vrrp-backup link up |
| 24.147 | switch1 log | bridge,stp bond-vrrp-backup:0  becomes Designated |
| 24.147 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_SYNCED |
| 24.147 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_LEARN |
| 24.147 | switch1 log | bridge,stp bond-vrrp-backup:0  learning |
| 24.147 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_FORWARD |
| 24.148 | switch1 log | bridge,stp bond-vrrp-backup:0  forwarding |
| 24.275 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.023 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.946 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 26.977 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 26.981 s) |
| 26.977 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 26.982 s) |
| 27.339 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 27.477 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 27.480 s) |
| 27.477 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 27.481 s) |
| 28.150 | vrrp-primary log | interface,warning uplink: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; 01:00:0c:cc:cc:cc ETHERTYPE 0x0004 |
| 31.977 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 31.982 s) |
| 31.978 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 31.982 s) |
| 32.025 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, reply absent at source; lost requests seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4; lost replies seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4 |
| 32.478 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.481 s) |
| 32.478 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.482 s) |
| 34.176 | state | Restore the backup's cable to switch1 pass |
| 34.176 | step | After the cable returns |
| 154.177 | step | Final observation |
| 184.177 | state | bridge host-entry sampling stopped |
| 184.177 | state | MLAG-state sampling stopped |
| 184.178 | state | host-bond sampling stopped |
| 184.178 | state | VRRP sampling stopped |
| 184.178 | steps | last step ended |
| 185.043 | state | check after the steps: pass |
| 185.043 | state | All four CHRs run the selected RouterOS build. pass |
| 185.043 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 185.043 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 185.043 | state | Both peers use the selected fallback setting. pass |
| 185.043 | state | The two router bonds can collect and distribute on both members. pass |
| 185.043 | state | Both bond members of all three hosts can collect and distribute. pass |
| 185.043 | state | The primary owns the VRRP address and the backup is ready. pass |
| 185.043 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 185.043 | streams | measurement ended; captures wait for final replies |
| 185.557 | stopped | captures and streams stopped |
| 185.594 | switch1 log | script,info networka backup-member-loss end |
| 185.635 | switch2 log | script,info networka backup-member-loss end |
| 185.681 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.722 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.729 | switch log | marker 'networka backup-member-loss end' written on switch1, switch2, vrrp-backup, vrrp-primary |
