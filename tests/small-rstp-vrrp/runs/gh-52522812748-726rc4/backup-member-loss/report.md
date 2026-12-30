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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.812401 | 13.822288 | 13.822288 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.812408 | 13.822292 | 13.822292 | pass |

## Frame counts · After the cable returns

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 34.812463 | 153.822509 | 153.822509 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 34.812469 | 153.822512 | 153.822512 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 142 | 154.81186 | 183.822644 | 183.822644 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 142 | 154.811867 | 183.822645 | 183.822645 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 890 frames (445 from 52:54:00:0f:65:01, 445 from 52:54:00:fa:57:01), most in 10 s: 54, from 0.821341 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 890 frames (445 from 52:54:00:0f:65:01, 445 from 52:54:00:fa:57:01), most in 10 s: 54, from 0.821333 s (quiet window), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 359 samples across 5 steps, longest interval 0.50018 s.
- switch2 · 360 samples across 5 steps, longest interval 0.500278 s.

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

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 369 samples, 0 unreachable, longest interval 0.500235 s.
- vrrp-backup · 369 samples, 0 unreachable, longest interval 0.501029 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 369 samples, 0 unreachable, longest interval 0.500525 s.
- switch2 · 369 samples, 0 unreachable, longest interval 0.500173 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.222 | 3.778 | 111 | 78 |
| switch1 | ether2 | -0.222 | 3.778 | 30 | 25 |
| switch1 | ether3 | -0.222 | 3.778 | 16 | 53 |
| switch1 | ether4 | -0.222 | 3.778 | 20 | 8 |
| switch1 | ether5 | -0.222 | 3.778 | 59 | 6 |
| switch1 | ether6 | -0.222 | 3.778 | 46 | 41 |
| switch1 | ether7 | -0.222 | 3.778 | 46 | 41 |
| switch1 | bond-vrrp-backup | -0.222 | 3.778 | 20 | 8 |
| switch1 | bond-vrrp-primary | -0.222 | 3.778 | 16 | 53 |
| switch1 | bridge | -0.222 | 3.778 | 0 | 3 |
| switch1 | host3 | -0.222 | 3.778 | 59 | 6 |
| switch1 | host4 | -0.222 | 3.778 | 46 | 41 |
| switch1 | host5 | -0.222 | 3.778 | 46 | 41 |
| switch1 | lo | -0.222 | 3.778 | 1 | 1 |
| switch1 | mgmt | -0.222 | 3.778 | 113 | 80 |
| switch2 | ether1 | -0.223 | 3.777 | 171 | 119 |
| switch2 | ether2 | -0.223 | 3.777 | 14 | 21 |
| switch2 | ether3 | -0.223 | 3.777 | 32 | 11 |
| switch2 | ether4 | -0.223 | 3.777 | 9 | 4 |
| switch2 | ether5 | -0.223 | 3.777 | 11 | 31 |
| switch2 | ether6 | -0.223 | 3.777 | 32 | 31 |
| switch2 | ether7 | -0.223 | 3.777 | 32 | 31 |
| switch2 | bond-vrrp-backup | -0.223 | 3.777 | 9 | 4 |
| switch2 | bond-vrrp-primary | -0.223 | 3.777 | 32 | 11 |
| switch2 | host3 | -0.223 | 3.777 | 11 | 31 |
| switch2 | host4 | -0.223 | 3.777 | 32 | 31 |
| switch2 | host5 | -0.223 | 3.777 | 32 | 31 |
| switch2 | mgmt | -0.223 | 3.777 | 171 | 118 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.778 | 13.778 | 268 | 208 |
| switch1 | ether2 | 3.778 | 13.778 | 32 | 20 |
| switch1 | ether3 | 3.778 | 13.778 | 9 | 103 |
| switch1 | ether4 | 3.778 | 13.778 | 22 | 8 |
| switch1 | ether5 | 3.778 | 13.778 | 104 | 10 |
| switch1 | ether6 | 3.778 | 13.778 | 96 | 96 |
| switch1 | ether7 | 3.778 | 13.778 | 96 | 96 |
| switch1 | bond-vrrp-backup | 3.778 | 13.778 | 22 | 8 |
| switch1 | bond-vrrp-primary | 3.778 | 13.778 | 9 | 103 |
| switch1 | host3 | 3.778 | 13.778 | 116 | 11 |
| switch1 | host4 | 3.778 | 13.778 | 107 | 107 |
| switch1 | host5 | 3.778 | 13.778 | 107 | 107 |
| switch1 | mgmt | 3.778 | 13.778 | 297 | 232 |
| switch2 | ether1 | 3.777 | 13.777 | 283 | 219 |
| switch2 | ether2 | 3.777 | 13.777 | 33 | 46 |
| switch2 | ether3 | 3.777 | 13.777 | 116 | 10 |
| switch2 | ether4 | 3.777 | 13.777 | 18 | 13 |
| switch2 | ether5 | 3.777 | 13.777 | 17 | 107 |
| switch2 | ether6 | 3.777 | 13.777 | 111 | 107 |
| switch2 | ether7 | 3.777 | 13.777 | 111 | 107 |
| switch2 | bond-vrrp-backup | 3.777 | 13.777 | 18 | 13 |
| switch2 | bond-vrrp-primary | 3.777 | 13.777 | 116 | 10 |
| switch2 | bridge | 3.777 | 13.777 | 0 | 3 |
| switch2 | host3 | 3.777 | 13.777 | 17 | 107 |
| switch2 | host4 | 3.777 | 13.777 | 111 | 107 |
| switch2 | host5 | 3.777 | 13.777 | 111 | 107 |
| switch2 | lo | 3.777 | 13.777 | 1 | 1 |
| switch2 | mgmt | 3.777 | 13.777 | 285 | 221 |

**Withdraw the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.778 | 23.778 | 294 | 232 |
| switch1 | ether2 | 13.778 | 23.778 | 34 | 24 |
| switch1 | ether3 | 13.778 | 23.778 | 9 | 117 |
| switch1 | ether4 | 13.778 | 23.778 | 2 | 1 |
| switch1 | ether5 | 13.778 | 23.778 | 116 | 10 |
| switch1 | ether6 | 13.778 | 23.778 | 106 | 107 |
| switch1 | ether7 | 13.778 | 23.778 | 106 | 107 |
| switch1 | bond-vrrp-backup | 13.778 | 23.778 | 2 | 1 |
| switch1 | bond-vrrp-primary | 13.778 | 23.778 | 9 | 117 |
| switch1 | host3 | 13.778 | 23.778 | 115 | 10 |
| switch1 | host4 | 13.778 | 23.778 | 106 | 106 |
| switch1 | host5 | 13.778 | 23.778 | 105 | 107 |
| switch1 | mgmt | 13.778 | 23.778 | 295 | 231 |
| switch2 | ether1 | 13.777 | 23.777 | 291 | 221 |
| switch2 | ether2 | 13.777 | 23.777 | 24 | 34 |
| switch2 | ether3 | 13.777 | 23.777 | 106 | 10 |
| switch2 | ether4 | 13.777 | 23.777 | 18 | 9 |
| switch2 | ether5 | 13.777 | 23.777 | 10 | 107 |
| switch2 | ether6 | 13.777 | 23.777 | 105 | 106 |
| switch2 | ether7 | 13.777 | 23.777 | 105 | 106 |
| switch2 | bond-vrrp-backup | 13.777 | 23.777 | 18 | 9 |
| switch2 | bond-vrrp-primary | 13.777 | 23.777 | 106 | 10 |
| switch2 | host3 | 13.777 | 23.777 | 10 | 107 |
| switch2 | host4 | 13.777 | 23.777 | 105 | 106 |
| switch2 | host5 | 13.777 | 23.777 | 105 | 106 |
| switch2 | mgmt | 13.777 | 23.777 | 291 | 221 |

**Restore the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 23.778 | 33.778 | 330 | 252 |
| switch1 | ether2 | 23.778 | 33.778 | 52 | 38 |
| switch1 | ether3 | 23.778 | 33.778 | 20 | 132 |
| switch1 | ether4 | 23.778 | 33.778 | 38 | 19 |
| switch1 | ether5 | 23.778 | 33.778 | 139 | 11 |
| switch1 | ether6 | 23.778 | 33.778 | 121 | 116 |
| switch1 | ether7 | 23.778 | 33.778 | 121 | 116 |
| switch1 | bond-vrrp-backup | 23.778 | 33.778 | 38 | 19 |
| switch1 | bond-vrrp-primary | 23.778 | 33.778 | 20 | 132 |
| switch1 | bridge | 23.778 | 33.778 | 0 | 3 |
| switch1 | host3 | 23.778 | 33.778 | 128 | 10 |
| switch1 | host4 | 23.778 | 33.778 | 110 | 106 |
| switch1 | host5 | 23.778 | 33.778 | 111 | 105 |
| switch1 | lo | 23.778 | 33.778 | 1 | 1 |
| switch1 | mgmt | 23.778 | 33.778 | 302 | 230 |
| switch2 | ether1 | 23.777 | 33.777 | 291 | 225 |
| switch2 | ether2 | 23.777 | 33.777 | 29 | 41 |
| switch2 | ether3 | 23.777 | 33.777 | 106 | 15 |
| switch2 | ether4 | 23.777 | 33.777 | 17 | 9 |
| switch2 | ether5 | 23.777 | 33.777 | 14 | 105 |
| switch2 | ether6 | 23.777 | 33.777 | 105 | 105 |
| switch2 | ether7 | 23.777 | 33.777 | 105 | 105 |
| switch2 | bond-vrrp-backup | 23.777 | 33.777 | 17 | 9 |
| switch2 | bond-vrrp-primary | 23.777 | 33.777 | 106 | 15 |
| switch2 | host3 | 23.777 | 33.777 | 14 | 105 |
| switch2 | host4 | 23.777 | 33.777 | 105 | 105 |
| switch2 | host5 | 23.777 | 33.777 | 105 | 105 |
| switch2 | mgmt | 23.777 | 33.777 | 291 | 225 |

**After the cable returns**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.778 | 153.778 | 3581 | 2748 |
| switch1 | ether2 | 33.778 | 153.778 | 461 | 338 |
| switch1 | ether3 | 33.778 | 153.778 | 148 | 1413 |
| switch1 | ether4 | 33.778 | 153.778 | 269 | 126 |
| switch1 | ether5 | 33.778 | 153.778 | 1438 | 122 |
| switch1 | ether6 | 33.778 | 153.778 | 1285 | 1272 |
| switch1 | ether7 | 33.778 | 153.778 | 1285 | 1272 |
| switch1 | bond-vrrp-backup | 33.778 | 153.778 | 269 | 126 |
| switch1 | bond-vrrp-primary | 33.778 | 153.778 | 148 | 1413 |
| switch1 | bridge | 33.778 | 153.778 | 0 | 12 |
| switch1 | host3 | 33.778 | 153.778 | 1438 | 122 |
| switch1 | host4 | 33.778 | 153.778 | 1285 | 1272 |
| switch1 | host5 | 33.778 | 153.778 | 1285 | 1272 |
| switch1 | lo | 33.778 | 153.778 | 4 | 4 |
| switch1 | mgmt | 33.778 | 153.778 | 3589 | 2755 |
| switch2 | ether1 | 33.777 | 153.777 | 3566 | 2730 |
| switch2 | ether2 | 33.777 | 153.777 | 338 | 462 |
| switch2 | ether3 | 33.777 | 153.777 | 1300 | 141 |
| switch2 | ether4 | 33.777 | 153.777 | 150 | 125 |
| switch2 | ether5 | 33.777 | 153.777 | 169 | 1276 |
| switch2 | ether6 | 33.777 | 153.777 | 1283 | 1270 |
| switch2 | ether7 | 33.777 | 153.777 | 1283 | 1270 |
| switch2 | bond-vrrp-backup | 33.777 | 153.777 | 150 | 125 |
| switch2 | bond-vrrp-primary | 33.777 | 153.777 | 1300 | 141 |
| switch2 | bridge | 33.777 | 153.777 | 0 | 12 |
| switch2 | host3 | 33.777 | 153.777 | 169 | 1276 |
| switch2 | host4 | 33.777 | 153.777 | 1283 | 1270 |
| switch2 | host5 | 33.777 | 153.777 | 1283 | 1270 |
| switch2 | lo | 33.777 | 153.777 | 4 | 4 |
| switch2 | mgmt | 33.777 | 153.777 | 3574 | 2737 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 153.778 | 183.778 | 902 | 684 |
| switch1 | ether2 | 153.778 | 183.778 | 112 | 83 |
| switch1 | ether3 | 153.778 | 183.778 | 36 | 352 |
| switch1 | ether4 | 153.778 | 183.778 | 66 | 32 |
| switch1 | ether5 | 153.778 | 183.778 | 358 | 28 |
| switch1 | ether6 | 153.778 | 183.778 | 321 | 317 |
| switch1 | ether7 | 153.778 | 183.778 | 321 | 317 |
| switch1 | bond-vrrp-backup | 153.778 | 183.778 | 66 | 32 |
| switch1 | bond-vrrp-primary | 153.778 | 183.778 | 36 | 352 |
| switch1 | bridge | 153.778 | 183.778 | 0 | 3 |
| switch1 | host3 | 153.778 | 183.778 | 358 | 28 |
| switch1 | host4 | 153.778 | 183.778 | 321 | 317 |
| switch1 | host5 | 153.778 | 183.778 | 321 | 317 |
| switch1 | lo | 153.778 | 183.778 | 1 | 1 |
| switch1 | mgmt | 153.778 | 183.778 | 904 | 686 |
| switch2 | ether1 | 153.777 | 183.777 | 887 | 672 |
| switch2 | ether2 | 153.777 | 183.777 | 83 | 112 |
| switch2 | ether3 | 153.777 | 183.777 | 325 | 34 |
| switch2 | ether4 | 153.777 | 183.777 | 38 | 32 |
| switch2 | ether5 | 153.777 | 183.777 | 41 | 318 |
| switch2 | ether6 | 153.777 | 183.777 | 320 | 317 |
| switch2 | ether7 | 153.777 | 183.777 | 320 | 317 |
| switch2 | bond-vrrp-backup | 153.777 | 183.777 | 38 | 32 |
| switch2 | bond-vrrp-primary | 153.777 | 183.777 | 325 | 34 |
| switch2 | bridge | 153.777 | 183.777 | 0 | 3 |
| switch2 | host3 | 153.777 | 183.777 | 41 | 318 |
| switch2 | host4 | 153.777 | 183.777 | 320 | 317 |
| switch2 | host5 | 153.777 | 183.777 | 320 | 317 |
| switch2 | lo | 153.777 | 183.777 | 1 | 1 |
| switch2 | mgmt | 153.777 | 183.777 | 889 | 673 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 922 samples, 0 unreachable, longest interval 0.200363 s.
- host5 · 922 samples, 0 unreachable, longest interval 0.200566 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.024 | 3.778 | 39 | 45 |
| host4 | eth2 | -0.024 | 3.778 | 39 | 45 |
| host5 | eth1 | -0.023 | 3.779 | 39 | 45 |
| host5 | eth2 | -0.023 | 3.779 | 39 | 45 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.778 | 13.782 | 108 | 107 |
| host4 | eth2 | 3.778 | 13.782 | 107 | 106 |
| host5 | eth1 | 3.779 | 13.782 | 107 | 106 |
| host5 | eth2 | 3.779 | 13.782 | 106 | 105 |

**Withdraw the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.782 | 23.986 | 108 | 108 |
| host4 | eth2 | 13.782 | 23.986 | 108 | 107 |
| host5 | eth1 | 13.782 | 23.987 | 110 | 108 |
| host5 | eth2 | 13.782 | 23.987 | 109 | 108 |

**Restore the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 23.986 | 33.990 | 106 | 110 |
| host4 | eth2 | 23.986 | 33.990 | 105 | 110 |
| host5 | eth1 | 23.987 | 33.990 | 105 | 111 |
| host5 | eth2 | 23.987 | 33.990 | 105 | 110 |

**After the cable returns**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 33.990 | 154.038 | 1272 | 1285 |
| host4 | eth2 | 33.990 | 154.038 | 1270 | 1283 |
| host5 | eth1 | 33.990 | 154.038 | 1272 | 1285 |
| host5 | eth2 | 33.990 | 154.038 | 1270 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 154.038 | 184.050 | 318 | 321 |
| host4 | eth2 | 154.038 | 184.050 | 318 | 321 |
| host5 | eth1 | 154.038 | 184.051 | 318 | 321 |
| host5 | eth2 | 154.038 | 184.051 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.277 | test | backup-member-loss started in lab small-rstp-vrrp |
| -0.650 | state | lab state before the test, try 1: pass |
| -0.617 | switch1 log | script,info networka backup-member-loss start |
| -0.568 | switch2 log | script,info networka backup-member-loss start |
| -0.527 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.487 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.478 | switch log | marker 'networka backup-member-loss start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.225 | state | check before the steps: pass |
| -0.225 | state | All four CHRs run the selected RouterOS build. pass |
| -0.225 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.225 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.225 | state | Both peers use the selected fallback setting. pass |
| -0.225 | state | The two router bonds can collect and distribute on both members. pass |
| -0.225 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.225 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.225 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.224 | state | watching MLAG state on switch1, switch2 |
| -0.224 | state | watching host bonds on host4, host5 |
| -0.224 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.224 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:65:05 |
| -0.224 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:65:05 |
| -0.223 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.223 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:65:06 |
| -0.223 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:65:06 |
| -0.223 | vrrp-primary VRRP | master (read ended at -0.189 s) |
| -0.222 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.222 | vrrp-backup VRRP | backup (read ended at -0.194 s) |
| -0.110 | capture | started at host3:bond0 |
| -0.110 | capture | started at host4:bond0 |
| -0.110 | capture | started at host4:eth1 |
| -0.110 | capture | started at host4:eth2 |
| -0.110 | capture | started at host5:bond0 |
| -0.110 | capture | started at host5:eth1 |
| -0.110 | capture | started at host5:eth2 |
| -0.110 | capture | started at switch1:eth3 |
| -0.110 | capture | started at switch2:eth1 |
| -0.110 | capture | started at vrrp-backup:eth1 |
| -0.060 | capture | started at switch1:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.916 | quiet window | clean |
| 3.916 | state | watching bridge host entries on switch1, switch2 |
| 3.917 | step | Steady traffic |
| 3.917 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.921 s) |
| 4.417 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.421 s) |
| 13.917 | step | Withdraw the backup's cable to switch1 |
| 13.947 | cable | vrrp-backup:eth1 set down |
| 13.947 | cable | vrrp-backup:eth1 down at both ends |
| 13.976 | vrrp-backup log | interface,info ether2 link down |
| 13.977 | switch1 log | interface,info ether4 link down |
| 14.015 | switch1 log | interface,info bond-vrrp-backup link down |
| 24.034 | state | Withdraw the backup's cable to switch1 pass |
| 24.034 | step | Restore the backup's cable to switch1 |
| 24.053 | cable | vrrp-backup:eth1 set up |
| 24.053 | cable | vrrp-backup:eth1 up at both ends |
| 24.135 | switch1 log | interface,info bond-vrrp-backup link up |
| 24.137 | switch1 log | bridge,stp bond-vrrp-backup:0  becomes Designated |
| 24.137 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_SYNCED |
| 24.138 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_LEARN |
| 24.138 | switch1 log | bridge,stp bond-vrrp-backup:0  learning |
| 24.138 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_FORWARD |
| 24.138 | switch1 log | bridge,stp bond-vrrp-backup:0  forwarding |
| 24.969 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.972 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 34.125 | state | Restore the backup's cable to switch1 pass |
| 34.125 | step | After the cable returns |
| 154.125 | step | Final observation |
| 184.125 | state | bridge host-entry sampling stopped |
| 184.126 | state | MLAG-state sampling stopped |
| 184.126 | state | host-bond sampling stopped |
| 184.126 | state | VRRP sampling stopped |
| 184.126 | steps | last step ended |
| 184.992 | state | check after the steps: pass |
| 184.992 | state | All four CHRs run the selected RouterOS build. pass |
| 184.992 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 184.992 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 184.992 | state | Both peers use the selected fallback setting. pass |
| 184.992 | state | The two router bonds can collect and distribute on both members. pass |
| 184.992 | state | Both bond members of all three hosts can collect and distribute. pass |
| 184.992 | state | The primary owns the VRRP address and the backup is ready. pass |
| 184.992 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 184.992 | streams | measurement ended; captures wait for final replies |
| 185.507 | stopped | captures and streams stopped |
| 185.534 | switch1 log | script,info networka backup-member-loss end |
| 185.564 | switch2 log | script,info networka backup-member-loss end |
| 185.599 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.635 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.643 | switch log | marker 'networka backup-member-loss end' written on switch1, switch2, vrrp-backup, vrrp-primary |
