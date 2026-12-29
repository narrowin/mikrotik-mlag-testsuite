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
| Restore the backup's cable to switch1 | host3:bond0 → 10.0.20.254 | 0 s | 4 at one ping every 100 ms | 0.312021 to 0.52359 s | fail |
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
- host4-to-host5-via-switch1 requests at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Frame counts · Steady traffic

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 3.965991 | 12.967489 | 12.967489 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 3.966 | 12.96749 | 12.96749 | pass |

## Frame counts · After the cable returns

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 572 | 34.261223 | 153.98056 | 153.98056 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 572 | 34.261217 | 153.980557 | 153.980557 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 142 | 154.960243 | 183.961604 | 183.961604 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 142 | 154.960235 | 183.961607 | 183.961607 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 892 frames (446 from 52:54:00:39:58:01, 446 from 52:54:00:d6:d6:01), most in 10 s: 58, from 21.9591 s (Withdraw the backup's cable to switch1), most in 1 s: 12 · pass.
- switch2:eth1 · 892 frames (446 from 52:54:00:39:58:01, 446 from 52:54:00:d6:d6:01), most in 10 s: 58, from 21.9591 s (Withdraw the backup's cable to switch1), most in 1 s: 12 · pass.

## Bridge host entries

**fail**
- switch1 · 359 samples across 5 steps, longest interval 0.500242 s.
- switch2 · 359 samples across 5 steps, longest interval 0.500367 s.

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

- vrrp-primary · 369 samples, 0 unreachable, longest interval 0.501193 s.
- vrrp-backup · 369 samples, 0 unreachable, longest interval 0.502191 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 369 samples, 0 unreachable, longest interval 0.500187 s.
- switch2 · 369 samples, 0 unreachable, longest interval 0.500329 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.172 | 3.828 | 190 | 140 |
| switch1 | ether2 | -0.172 | 3.828 | 43 | 36 |
| switch1 | ether3 | -0.172 | 3.828 | 20 | 59 |
| switch1 | ether4 | -0.172 | 3.828 | 31 | 10 |
| switch1 | ether5 | -0.172 | 3.828 | 65 | 9 |
| switch1 | ether6 | -0.172 | 3.828 | 49 | 44 |
| switch1 | ether7 | -0.172 | 3.828 | 49 | 44 |
| switch1 | bond-vrrp-backup | -0.172 | 3.828 | 31 | 10 |
| switch1 | bond-vrrp-primary | -0.172 | 3.828 | 20 | 59 |
| switch1 | bridge | -0.172 | 3.828 | 0 | 3 |
| switch1 | host3 | -0.172 | 3.828 | 65 | 9 |
| switch1 | host4 | -0.172 | 3.828 | 49 | 44 |
| switch1 | host5 | -0.172 | 3.828 | 49 | 44 |
| switch1 | lo | -0.172 | 3.828 | 1 | 1 |
| switch1 | mgmt | -0.172 | 3.828 | 192 | 139 |
| switch2 | ether1 | -0.172 | 3.828 | 200 | 145 |
| switch2 | ether2 | -0.172 | 3.828 | 25 | 31 |
| switch2 | ether3 | -0.172 | 3.828 | 53 | 12 |
| switch2 | ether4 | -0.172 | 3.828 | 19 | 9 |
| switch2 | ether5 | -0.172 | 3.828 | 20 | 42 |
| switch2 | ether6 | -0.172 | 3.828 | 47 | 42 |
| switch2 | ether7 | -0.172 | 3.828 | 47 | 42 |
| switch2 | bond-vrrp-backup | -0.172 | 3.828 | 19 | 9 |
| switch2 | bond-vrrp-primary | -0.172 | 3.828 | 53 | 12 |
| switch2 | bridge | -0.172 | 3.828 | 0 | 3 |
| switch2 | host3 | -0.172 | 3.828 | 20 | 42 |
| switch2 | host4 | -0.172 | 3.828 | 47 | 42 |
| switch2 | host5 | -0.172 | 3.828 | 47 | 42 |
| switch2 | lo | -0.172 | 3.828 | 1 | 1 |
| switch2 | mgmt | -0.172 | 3.828 | 202 | 143 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.828 | 13.828 | 296 | 224 |
| switch1 | ether2 | 3.828 | 13.828 | 37 | 24 |
| switch1 | ether3 | 3.828 | 13.828 | 10 | 117 |
| switch1 | ether4 | 3.828 | 13.828 | 20 | 9 |
| switch1 | ether5 | 3.828 | 13.828 | 116 | 11 |
| switch1 | ether6 | 3.828 | 13.828 | 107 | 108 |
| switch1 | ether7 | 3.828 | 13.828 | 107 | 108 |
| switch1 | bond-vrrp-backup | 3.828 | 13.828 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.828 | 13.828 | 10 | 117 |
| switch1 | host3 | 3.828 | 13.828 | 116 | 11 |
| switch1 | host4 | 3.828 | 13.828 | 107 | 108 |
| switch1 | host5 | 3.828 | 13.828 | 107 | 108 |
| switch1 | mgmt | 3.828 | 13.828 | 296 | 223 |
| switch2 | ether1 | 3.828 | 13.828 | 294 | 220 |
| switch2 | ether2 | 3.828 | 13.828 | 24 | 37 |
| switch2 | ether3 | 3.828 | 13.828 | 106 | 9 |
| switch2 | ether4 | 3.828 | 13.828 | 9 | 9 |
| switch2 | ether5 | 3.828 | 13.828 | 10 | 107 |
| switch2 | ether6 | 3.828 | 13.828 | 106 | 106 |
| switch2 | ether7 | 3.828 | 13.828 | 106 | 106 |
| switch2 | bond-vrrp-backup | 3.828 | 13.828 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.828 | 13.828 | 106 | 9 |
| switch2 | host3 | 3.828 | 13.828 | 10 | 107 |
| switch2 | host4 | 3.828 | 13.828 | 106 | 106 |
| switch2 | host5 | 3.828 | 13.828 | 106 | 106 |
| switch2 | mgmt | 3.828 | 13.828 | 294 | 220 |

**Withdraw the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.828 | 23.828 | 301 | 228 |
| switch1 | ether2 | 13.828 | 23.828 | 35 | 24 |
| switch1 | ether3 | 13.828 | 23.828 | 9 | 115 |
| switch1 | ether5 | 13.828 | 23.828 | 115 | 9 |
| switch1 | ether6 | 13.828 | 23.828 | 106 | 105 |
| switch1 | ether7 | 13.828 | 23.828 | 105 | 106 |
| switch1 | bond-vrrp-primary | 13.828 | 23.828 | 9 | 115 |
| switch1 | host3 | 13.828 | 23.828 | 115 | 9 |
| switch1 | host4 | 13.828 | 23.828 | 106 | 105 |
| switch1 | host5 | 13.828 | 23.828 | 105 | 106 |
| switch1 | mgmt | 13.828 | 23.828 | 300 | 227 |
| switch2 | ether1 | 13.828 | 23.828 | 290 | 225 |
| switch2 | ether2 | 13.828 | 23.828 | 24 | 35 |
| switch2 | ether3 | 13.828 | 23.828 | 105 | 9 |
| switch2 | ether4 | 13.828 | 23.828 | 19 | 9 |
| switch2 | ether5 | 13.828 | 23.828 | 9 | 105 |
| switch2 | ether6 | 13.828 | 23.828 | 106 | 106 |
| switch2 | ether7 | 13.828 | 23.828 | 106 | 106 |
| switch2 | bond-vrrp-backup | 13.828 | 23.828 | 19 | 9 |
| switch2 | bond-vrrp-primary | 13.828 | 23.828 | 105 | 9 |
| switch2 | host3 | 13.828 | 23.828 | 9 | 105 |
| switch2 | host4 | 13.828 | 23.828 | 106 | 106 |
| switch2 | host5 | 13.828 | 23.828 | 106 | 106 |
| switch2 | mgmt | 13.828 | 23.828 | 290 | 225 |

**Restore the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 23.828 | 33.828 | 307 | 226 |
| switch1 | ether2 | 23.828 | 33.828 | 63 | 48 |
| switch1 | ether3 | 23.828 | 33.828 | 27 | 112 |
| switch1 | ether4 | 23.828 | 33.828 | 38 | 33 |
| switch1 | ether5 | 23.828 | 33.828 | 131 | 12 |
| switch1 | ether6 | 23.828 | 33.828 | 107 | 104 |
| switch1 | ether7 | 23.828 | 33.828 | 108 | 103 |
| switch1 | bond-vrrp-backup | 23.828 | 33.828 | 38 | 33 |
| switch1 | bond-vrrp-primary | 23.828 | 33.828 | 27 | 112 |
| switch1 | bridge | 23.828 | 33.828 | 0 | 3 |
| switch1 | host3 | 23.828 | 33.828 | 131 | 12 |
| switch1 | host4 | 23.828 | 33.828 | 107 | 104 |
| switch1 | host5 | 23.828 | 33.828 | 108 | 103 |
| switch1 | lo | 23.828 | 33.828 | 1 | 1 |
| switch1 | mgmt | 23.828 | 33.828 | 309 | 228 |
| switch2 | ether1 | 23.828 | 33.828 | 294 | 230 |
| switch2 | ether2 | 23.828 | 33.828 | 48 | 63 |
| switch2 | ether3 | 23.828 | 33.828 | 107 | 19 |
| switch2 | ether4 | 23.828 | 33.828 | 30 | 17 |
| switch2 | ether5 | 23.828 | 33.828 | 30 | 104 |
| switch2 | ether6 | 23.828 | 33.828 | 107 | 103 |
| switch2 | ether7 | 23.828 | 33.828 | 107 | 103 |
| switch2 | bond-vrrp-backup | 23.828 | 33.828 | 30 | 17 |
| switch2 | bond-vrrp-primary | 23.828 | 33.828 | 107 | 19 |
| switch2 | bridge | 23.828 | 33.828 | 0 | 3 |
| switch2 | host3 | 23.828 | 33.828 | 30 | 104 |
| switch2 | host4 | 23.828 | 33.828 | 107 | 103 |
| switch2 | host5 | 23.828 | 33.828 | 107 | 103 |
| switch2 | lo | 23.828 | 33.828 | 1 | 1 |
| switch2 | mgmt | 23.828 | 33.828 | 296 | 232 |

**After the cable returns**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.828 | 153.828 | 3566 | 2649 |
| switch1 | ether2 | 33.828 | 153.828 | 455 | 332 |
| switch1 | ether3 | 33.828 | 153.828 | 147 | 1410 |
| switch1 | ether4 | 33.828 | 153.828 | 267 | 126 |
| switch1 | ether5 | 33.828 | 153.828 | 1436 | 120 |
| switch1 | ether6 | 33.828 | 153.828 | 1286 | 1271 |
| switch1 | ether7 | 33.828 | 153.828 | 1286 | 1271 |
| switch1 | bond-vrrp-backup | 33.828 | 153.828 | 267 | 126 |
| switch1 | bond-vrrp-primary | 33.828 | 153.828 | 147 | 1410 |
| switch1 | bridge | 33.828 | 153.828 | 0 | 12 |
| switch1 | host3 | 33.828 | 153.828 | 1436 | 120 |
| switch1 | host4 | 33.828 | 153.828 | 1286 | 1271 |
| switch1 | host5 | 33.828 | 153.828 | 1286 | 1271 |
| switch1 | lo | 33.828 | 153.828 | 4 | 4 |
| switch1 | mgmt | 33.828 | 153.828 | 3574 | 2656 |
| switch2 | ether1 | 33.828 | 153.828 | 3555 | 2675 |
| switch2 | ether2 | 33.828 | 153.828 | 332 | 455 |
| switch2 | ether3 | 33.828 | 153.828 | 1299 | 137 |
| switch2 | ether4 | 33.828 | 153.828 | 149 | 125 |
| switch2 | ether5 | 33.828 | 153.828 | 165 | 1273 |
| switch2 | ether6 | 33.828 | 153.828 | 1283 | 1269 |
| switch2 | ether7 | 33.828 | 153.828 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 33.828 | 153.828 | 149 | 125 |
| switch2 | bond-vrrp-primary | 33.828 | 153.828 | 1299 | 137 |
| switch2 | bridge | 33.828 | 153.828 | 0 | 12 |
| switch2 | host3 | 33.828 | 153.828 | 165 | 1273 |
| switch2 | host4 | 33.828 | 153.828 | 1283 | 1269 |
| switch2 | host5 | 33.828 | 153.828 | 1283 | 1269 |
| switch2 | lo | 33.828 | 153.828 | 4 | 4 |
| switch2 | mgmt | 33.828 | 153.828 | 3563 | 2682 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 153.828 | 183.828 | 885 | 639 |
| switch1 | ether2 | 153.828 | 183.828 | 112 | 83 |
| switch1 | ether3 | 153.828 | 183.828 | 36 | 353 |
| switch1 | ether4 | 153.828 | 183.828 | 67 | 32 |
| switch1 | ether5 | 153.828 | 183.828 | 359 | 30 |
| switch1 | ether6 | 153.828 | 183.828 | 321 | 318 |
| switch1 | ether7 | 153.828 | 183.828 | 321 | 318 |
| switch1 | bond-vrrp-backup | 153.828 | 183.828 | 67 | 32 |
| switch1 | bond-vrrp-primary | 153.828 | 183.828 | 36 | 353 |
| switch1 | bridge | 153.828 | 183.828 | 0 | 3 |
| switch1 | host3 | 153.828 | 183.828 | 359 | 30 |
| switch1 | host4 | 153.828 | 183.828 | 321 | 318 |
| switch1 | host5 | 153.828 | 183.828 | 321 | 318 |
| switch1 | lo | 153.828 | 183.828 | 1 | 1 |
| switch1 | mgmt | 153.828 | 183.828 | 887 | 641 |
| switch2 | ether1 | 153.828 | 183.828 | 896 | 673 |
| switch2 | ether2 | 153.828 | 183.828 | 83 | 112 |
| switch2 | ether3 | 153.828 | 183.828 | 325 | 34 |
| switch2 | ether4 | 153.828 | 183.828 | 37 | 32 |
| switch2 | ether5 | 153.828 | 183.828 | 41 | 319 |
| switch2 | ether6 | 153.828 | 183.828 | 321 | 318 |
| switch2 | ether7 | 153.828 | 183.828 | 321 | 318 |
| switch2 | bond-vrrp-backup | 153.828 | 183.828 | 37 | 32 |
| switch2 | bond-vrrp-primary | 153.828 | 183.828 | 325 | 34 |
| switch2 | bridge | 153.828 | 183.828 | 0 | 3 |
| switch2 | host3 | 153.828 | 183.828 | 41 | 319 |
| switch2 | host4 | 153.828 | 183.828 | 321 | 318 |
| switch2 | host5 | 153.828 | 183.828 | 321 | 318 |
| switch2 | lo | 153.828 | 183.828 | 1 | 1 |
| switch2 | mgmt | 153.828 | 183.828 | 898 | 674 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 921 samples, 0 unreachable, longest interval 0.353007 s.
- host5 · 921 samples, 0 unreachable, longest interval 0.354238 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.172 | 3.830 | 42 | 41 |
| host4 | eth2 | -0.172 | 3.830 | 42 | 46 |
| host5 | eth1 | -0.171 | 3.831 | 42 | 41 |
| host5 | eth2 | -0.171 | 3.831 | 42 | 46 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.830 | 13.836 | 107 | 106 |
| host4 | eth2 | 3.830 | 13.836 | 106 | 106 |
| host5 | eth1 | 3.831 | 13.835 | 107 | 106 |
| host5 | eth2 | 3.831 | 13.835 | 106 | 106 |

**Withdraw the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.836 | 24.040 | 108 | 109 |
| host4 | eth2 | 13.836 | 24.040 | 108 | 107 |
| host5 | eth1 | 13.835 | 24.039 | 109 | 108 |
| host5 | eth2 | 13.835 | 24.039 | 108 | 107 |

**Restore the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 24.040 | 33.997 | 104 | 108 |
| host4 | eth2 | 24.040 | 33.997 | 103 | 108 |
| host5 | eth1 | 24.039 | 33.998 | 103 | 109 |
| host5 | eth2 | 24.039 | 33.998 | 103 | 108 |

**After the cable returns**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 33.997 | 154.050 | 1272 | 1285 |
| host4 | eth2 | 33.997 | 154.050 | 1270 | 1283 |
| host5 | eth1 | 33.998 | 154.050 | 1272 | 1285 |
| host5 | eth2 | 33.998 | 154.050 | 1270 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 154.050 | 184.063 | 316 | 320 |
| host4 | eth2 | 154.050 | 184.063 | 316 | 320 |
| host5 | eth1 | 154.050 | 184.063 | 316 | 320 |
| host5 | eth2 | 154.050 | 184.063 | 316 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.152 | test | backup-member-loss started in lab small-rstp-vrrp |
| -0.542 | state | lab state before the test, try 1: pass |
| -0.517 | switch1 log | script,info networka backup-member-loss start |
| -0.489 | switch2 log | script,info networka backup-member-loss start |
| -0.460 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.429 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.426 | switch log | marker 'networka backup-member-loss start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.173 | state | check before the steps: pass |
| -0.173 | state | All four CHRs run the selected RouterOS build. pass |
| -0.173 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.173 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.173 | state | Both peers use the selected fallback setting. pass |
| -0.173 | state | The two router bonds can collect and distribute on both members. pass |
| -0.173 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.173 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.173 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.173 | state | watching MLAG state on switch1, switch2 |
| -0.173 | state | watching host bonds on host4, host5 |
| -0.173 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.172 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.172 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.172 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d6:d6:05 |
| -0.172 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d6:d6:05 |
| -0.171 | vrrp-primary VRRP | master (read ended at -0.127 s) |
| -0.171 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d6:d6:06 |
| -0.171 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d6:d6:06 |
| -0.171 | vrrp-backup VRRP | backup (read ended at -0.137 s) |
| -0.060 | capture | started at host3:bond0 |
| -0.060 | capture | started at host4:bond0 |
| -0.060 | capture | started at host4:eth1 |
| -0.060 | capture | started at host4:eth2 |
| -0.060 | capture | started at host5:bond0 |
| -0.059 | capture | started at host5:eth1 |
| -0.059 | capture | started at host5:eth2 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth3 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at vrrp-backup:eth1 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.933 | quiet window | clean |
| 3.933 | state | watching bridge host entries on switch1, switch2 |
| 3.934 | step | Steady traffic |
| 4.433 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.437 s) |
| 4.434 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.437 s) |
| 13.934 | step | Withdraw the backup's cable to switch1 |
| 13.964 | cable | vrrp-backup:eth1 set down |
| 13.965 | cable | vrrp-backup:eth1 down at both ends |
| 13.997 | switch1 log | interface,info bond-vrrp-backup link down |
| 14.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.229 | vrrp-backup log | interface,info ether2 link down |
| 14.862 | switch1 log | interface,info ether4 link down |
| 24.052 | state | Withdraw the backup's cable to switch1 pass |
| 24.052 | step | Restore the backup's cable to switch1 |
| 24.070 | cable | vrrp-backup:eth1 set up |
| 24.071 | cable | vrrp-backup:eth1 up at both ends |
| 24.117 | switch1 log | interface,info bond-vrrp-backup link up |
| 24.119 | switch1 log | bridge,stp bond-vrrp-backup:0  becomes Designated |
| 24.119 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_SYNCED |
| 24.119 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_LEARN |
| 24.119 | switch1 log | bridge,stp bond-vrrp-backup:0  learning |
| 24.119 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_FORWARD |
| 24.119 | switch1 log | bridge,stp bond-vrrp-backup:0  forwarding |
| 24.229 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.872 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.853 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 26.937 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 26.941 s) |
| 26.937 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 26.941 s) |
| 27.256 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 27.437 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 27.442 s) |
| 27.437 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 27.442 s) |
| 28.085 | vrrp-primary log | interface,warning uplink: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; 01:00:0c:cc:cc:cc ETHERTYPE 0x0004 |
| 31.866 | virtual-address | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.524 s, reply absent at source; lost requests seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4; lost replies seen at host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4 |
| 31.938 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 31.942 s) |
| 31.938 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 31.942 s) |
| 32.438 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.446 s) |
| 32.438 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.446 s) |
| 34.158 | state | Restore the backup's cable to switch1 pass |
| 34.158 | step | After the cable returns |
| 154.158 | step | Final observation |
| 184.158 | state | bridge host-entry sampling stopped |
| 184.159 | state | MLAG-state sampling stopped |
| 184.159 | state | host-bond sampling stopped |
| 184.159 | state | VRRP sampling stopped |
| 184.159 | steps | last step ended |
| 185.046 | state | check after the steps: pass |
| 185.046 | state | All four CHRs run the selected RouterOS build. pass |
| 185.046 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 185.046 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 185.046 | state | Both peers use the selected fallback setting. pass |
| 185.046 | state | The two router bonds can collect and distribute on both members. pass |
| 185.046 | state | Both bond members of all three hosts can collect and distribute. pass |
| 185.046 | state | The primary owns the VRRP address and the backup is ready. pass |
| 185.046 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 185.046 | streams | measurement ended; captures wait for final replies |
| 185.557 | stopped | captures and streams stopped |
| 185.588 | switch1 log | script,info networka backup-member-loss end |
| 185.627 | switch2 log | script,info networka backup-member-loss end |
| 185.664 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.697 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.708 | switch log | marker 'networka backup-member-loss end' written on switch1, switch2, vrrp-backup, vrrp-primary |
