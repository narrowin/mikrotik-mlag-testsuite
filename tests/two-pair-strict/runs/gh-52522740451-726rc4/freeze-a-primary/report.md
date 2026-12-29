# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Pause the MLAG primary of pair A: The TAP counters did not show traffic toward the paused guest and from the resumed guest.
- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · error

The TAP counters did not show traffic toward the paused guest and from the resumed guest.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 195 at one ping every 100 ms | 20.176 to 20.383 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 195 at one ping every 100 ms | 20.176 to 20.383 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 195 at one ping every 100 ms | 20.176 to 20.383 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 195 at one ping every 100 ms | 20.176 to 20.383 s | fail |
| Resume the same guest | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the original paths | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the original paths | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the original paths | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Baseline state** · pass
- All four bridges have the selected MLAG LACP fallback setting. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Path check · Verify the original paths

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 291 frames (127 from 52:54:00:77:3a:01, 164 from 52:54:00:ad:5c:01), most in 10 s: 120, from 28.5508 s (Resume the same guest), most in 1 s: 70 · pass.
- switch-a2:eth1 · 291 frames (127 from 52:54:00:77:3a:01, 164 from 52:54:00:ad:5c:01), most in 10 s: 120, from 28.5508 s (Resume the same guest), most in 1 s: 70 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 282 frames (141 from 52:54:00:46:a1:01, 141 from 52:54:00:73:ce:01), most in 10 s: 56, from 18.9931 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.
- switch-b2:eth1 · 282 frames (141 from 52:54:00:46:a1:01, 141 from 52:54:00:73:ce:01), most in 10 s: 56, from 18.9931 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500108 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500094 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500477 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.243 | 3.757 | 236 | 180 |
| switch-a2 | ether2 | -0.243 | 3.757 | 39 | 60 |
| switch-a2 | ether3 | -0.243 | 3.757 | 53 | 52 |
| switch-a2 | ether4 | -0.243 | 3.757 | 57 | 49 |
| switch-a2 | host2 | -0.243 | 3.757 | 57 | 49 |
| switch-a2 | inter-pair | -0.243 | 3.757 | 53 | 52 |
| switch-a2 | lo | -0.243 | 3.757 | 1 | 1 |
| switch-a2 | mgmt | -0.243 | 3.757 | 238 | 176 |
| switch-b1 | ether1 | -0.243 | 3.757 | 214 | 160 |
| switch-b1 | ether2 | -0.243 | 3.757 | 35 | 28 |
| switch-b1 | ether3 | -0.243 | 3.757 | 92 | 89 |
| switch-b1 | ether4 | -0.243 | 3.757 | 92 | 90 |
| switch-b1 | host1 | -0.243 | 3.757 | 92 | 90 |
| switch-b1 | inter-pair | -0.243 | 3.757 | 92 | 89 |
| switch-b1 | lo | -0.243 | 3.757 | 1 | 1 |
| switch-b1 | mgmt | -0.243 | 3.757 | 216 | 158 |
| switch-b2 | ether1 | -0.242 | 3.758 | 220 | 169 |
| switch-b2 | ether2 | -0.242 | 3.758 | 28 | 35 |
| switch-b2 | ether3 | -0.242 | 3.758 | 50 | 51 |
| switch-b2 | ether4 | -0.242 | 3.758 | 55 | 47 |
| switch-b2 | host1 | -0.242 | 3.758 | 55 | 47 |
| switch-b2 | inter-pair | -0.242 | 3.758 | 50 | 51 |
| switch-b2 | lo | -0.242 | 3.758 | 1 | 1 |
| switch-b2 | mgmt | -0.242 | 3.758 | 222 | 169 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.757 | 7.757 | 60 | 58 |
| switch-a2 | ether2 | 3.757 | 7.757 | 10 | 12 |
| switch-a2 | ether3 | 3.757 | 7.757 | 41 | 42 |
| switch-a2 | ether4 | 3.757 | 7.757 | 41 | 42 |
| switch-a2 | host2 | 3.757 | 7.757 | 41 | 42 |
| switch-a2 | inter-pair | 3.757 | 7.757 | 41 | 42 |
| switch-a2 | mgmt | 3.757 | 7.757 | 60 | 58 |
| switch-b1 | ether1 | 3.757 | 7.757 | 60 | 56 |
| switch-b1 | ether2 | 3.757 | 7.757 | 12 | 10 |
| switch-b1 | ether3 | 3.757 | 7.757 | 81 | 80 |
| switch-b1 | ether4 | 3.757 | 7.757 | 81 | 81 |
| switch-b1 | host1 | 3.757 | 7.757 | 81 | 81 |
| switch-b1 | inter-pair | 3.757 | 7.757 | 81 | 80 |
| switch-b1 | mgmt | 3.757 | 7.757 | 60 | 55 |
| switch-b2 | ether1 | 3.758 | 7.758 | 60 | 58 |
| switch-b2 | ether2 | 3.758 | 7.758 | 10 | 12 |
| switch-b2 | ether3 | 3.758 | 7.758 | 42 | 41 |
| switch-b2 | ether4 | 3.758 | 7.758 | 42 | 42 |
| switch-b2 | host1 | 3.758 | 7.758 | 42 | 42 |
| switch-b2 | inter-pair | 3.758 | 7.758 | 42 | 41 |
| switch-b2 | mgmt | 3.758 | 7.758 | 60 | 58 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.757 | 28.257 | 328 | 283 |
| switch-a2 | ether2 | 7.757 | 28.257 | 41 | 1 |
| switch-a2 | ether3 | 7.757 | 28.257 | 373 | 215 |
| switch-a2 | ether4 | 7.757 | 28.257 | 219 | 369 |
| switch-a2 | bridge | 7.757 | 28.257 | 3 | 0 |
| switch-a2 | host2 | 7.757 | 28.257 | 219 | 369 |
| switch-a2 | inter-pair | 7.757 | 28.257 | 373 | 215 |
| switch-a2 | lo | 7.757 | 28.257 | 1 | 1 |
| switch-a2 | mgmt | 7.757 | 28.257 | 329 | 283 |
| switch-b1 | ether1 | 7.757 | 28.257 | 322 | 280 |
| switch-b1 | ether2 | 7.757 | 28.257 | 47 | 53 |
| switch-b1 | ether3 | 7.757 | 28.257 | 303 | 15 |
| switch-b1 | ether4 | 7.757 | 28.257 | 32 | 379 |
| switch-b1 | host1 | 7.757 | 28.257 | 32 | 379 |
| switch-b1 | inter-pair | 7.757 | 28.257 | 303 | 15 |
| switch-b1 | mgmt | 7.757 | 28.257 | 322 | 280 |
| switch-b2 | ether1 | 7.758 | 28.258 | 322 | 286 |
| switch-b2 | ether2 | 7.758 | 28.258 | 53 | 47 |
| switch-b2 | ether3 | 7.758 | 28.258 | 215 | 373 |
| switch-b2 | ether4 | 7.758 | 28.258 | 377 | 211 |
| switch-b2 | host1 | 7.758 | 28.258 | 377 | 211 |
| switch-b2 | inter-pair | 7.758 | 28.258 | 215 | 373 |
| switch-b2 | lo | 7.758 | 28.258 | 1 | 1 |
| switch-b2 | mgmt | 7.758 | 28.258 | 324 | 287 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.257 | 53.257 | 477 | 411 |
| switch-a2 | ether2 | 28.257 | 53.257 | 96 | 103 |
| switch-a2 | ether3 | 28.257 | 53.257 | 276 | 264 |
| switch-a2 | ether4 | 28.257 | 53.257 | 266 | 275 |
| switch-a2 | bridge | 28.257 | 53.257 | 3 | 0 |
| switch-a2 | host2 | 28.257 | 53.257 | 266 | 275 |
| switch-a2 | inter-pair | 28.257 | 53.257 | 276 | 264 |
| switch-a2 | mgmt | 28.257 | 53.257 | 477 | 411 |
| switch-b1 | ether1 | 28.257 | 53.257 | 480 | 396 |
| switch-b1 | ether2 | 28.257 | 53.257 | 69 | 63 |
| switch-b1 | ether3 | 28.257 | 53.257 | 535 | 518 |
| switch-b1 | ether4 | 28.257 | 53.257 | 521 | 533 |
| switch-b1 | host1 | 28.257 | 53.257 | 521 | 533 |
| switch-b1 | inter-pair | 28.257 | 53.257 | 535 | 518 |
| switch-b1 | lo | 28.257 | 53.257 | 1 | 1 |
| switch-b1 | mgmt | 28.257 | 53.257 | 482 | 398 |
| switch-b2 | ether1 | 28.258 | 53.258 | 480 | 421 |
| switch-b2 | ether2 | 28.258 | 53.258 | 63 | 69 |
| switch-b2 | ether3 | 28.258 | 53.258 | 264 | 276 |
| switch-b2 | ether4 | 28.258 | 53.258 | 275 | 265 |
| switch-b2 | host1 | 28.258 | 53.258 | 275 | 265 |
| switch-b2 | inter-pair | 28.258 | 53.258 | 264 | 276 |
| switch-b2 | mgmt | 28.258 | 53.258 | 480 | 421 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.257 | 57.257 | 62 | 55 |
| switch-a2 | ether2 | 53.257 | 57.257 | 10 | 12 |
| switch-a2 | ether3 | 53.257 | 57.257 | 42 | 42 |
| switch-a2 | ether4 | 53.257 | 57.257 | 42 | 42 |
| switch-a2 | host2 | 53.257 | 57.257 | 42 | 42 |
| switch-a2 | inter-pair | 53.257 | 57.257 | 42 | 42 |
| switch-a2 | mgmt | 53.257 | 57.257 | 62 | 55 |
| switch-b1 | ether1 | 53.257 | 57.257 | 70 | 62 |
| switch-b1 | ether2 | 53.257 | 57.257 | 11 | 9 |
| switch-b1 | ether3 | 53.257 | 57.257 | 81 | 80 |
| switch-b1 | ether4 | 53.257 | 57.257 | 81 | 81 |
| switch-b1 | host1 | 53.257 | 57.257 | 81 | 81 |
| switch-b1 | inter-pair | 53.257 | 57.257 | 81 | 80 |
| switch-b1 | mgmt | 53.257 | 57.257 | 70 | 62 |
| switch-b2 | ether1 | 53.258 | 57.258 | 63 | 54 |
| switch-b2 | ether2 | 53.258 | 57.258 | 9 | 11 |
| switch-b2 | ether3 | 53.258 | 57.258 | 42 | 42 |
| switch-b2 | ether4 | 53.258 | 57.258 | 42 | 42 |
| switch-b2 | host1 | 53.258 | 57.258 | 42 | 42 |
| switch-b2 | inter-pair | 53.258 | 57.258 | 42 | 42 |
| switch-b2 | mgmt | 53.258 | 57.258 | 63 | 54 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 289 samples, 0 unreachable, longest interval 0.200351 s.
- host2 · 289 samples, 0 unreachable, longest interval 0.200846 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.042 | 3.960 | 80 | 80 |
| host1 | eth2 | -0.042 | 3.960 | 42 | 42 |
| host2 | eth1 | -0.042 | 3.960 | 80 | 80 |
| host2 | eth2 | -0.042 | 3.960 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.960 | 7.962 | 82 | 82 |
| host1 | eth2 | 3.960 | 7.962 | 42 | 42 |
| host2 | eth1 | 3.960 | 7.962 | 82 | 82 |
| host2 | eth2 | 3.960 | 7.962 | 42 | 42 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.962 | 28.371 | 387 | 27 |
| host1 | eth2 | 7.962 | 28.371 | 216 | 389 |
| host2 | eth1 | 7.962 | 28.371 | 44 | 10 |
| host2 | eth2 | 7.962 | 28.371 | 381 | 224 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.371 | 53.382 | 532 | 533 |
| host1 | eth2 | 28.371 | 53.382 | 264 | 267 |
| host2 | eth1 | 28.371 | 53.382 | 498 | 835 |
| host2 | eth2 | 28.371 | 53.382 | 267 | 265 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.382 | 57.384 | 83 | 82 |
| host1 | eth2 | 53.382 | 57.384 | 43 | 46 |
| host2 | eth1 | 53.382 | 57.384 | 83 | 83 |
| host2 | eth2 | 53.382 | 57.384 | 43 | 47 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.674251 to 59.0968 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.566 | test | freeze-a-primary started in lab two-pair-strict |
| -0.743 | state | lab state before the test, try 1: pass |
| -0.714 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.674 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.630 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.586 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.581 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.244 | state | check before the steps: pass |
| -0.244 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.244 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.244 | state | All four switches run with spanning tree off. pass |
| -0.244 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.244 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.244 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.244 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.244 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.244 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.244 | state | watching host bonds on host1, host2 |
| -0.243 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.243 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.242 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.242 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:46:a1:03 |
| -0.242 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:46:a1:03 |
| -0.242 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:3a:03 |
| -0.242 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:3a:03 |
| -0.116 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at switch-a2:eth1 |
| -0.066 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch-a1:eth1 |
| -0.065 | capture | started at switch-a1:eth2 |
| -0.065 | capture | started at switch-a2:eth2 |
| -0.065 | capture | started at switch-b1:eth1 |
| -0.065 | capture | started at switch-b1:eth2 |
| -0.065 | capture | started at switch-b2:eth1 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.021 | quiet window | clean |
| 4.021 | step | Baseline |
| 8.067 | state | Baseline pass |
| 8.067 | step | Pause the MLAG primary of pair A |
| 8.478 | guest pause | switch-a1: requesting a guest pause |
| 8.513 | host1-to-host2 | 195 pings lost at one ping every 100 ms, traffic stopped for 20.176 to 20.383 s, request absent at destination; lost requests seen at host1:eth1 195 of 195, host1:eth2 0 of 195, host2:eth1 163 of 195, host2:eth2 0 of 195, switch-a1:eth2 163 of 195, switch-a2:eth2 0 of 195, switch-b1:eth2 163 of 195, switch-b2:eth2 0 of 195 |
| 8.521 | host2-to-host1 | 195 pings lost at one ping every 100 ms, traffic stopped for 20.176 to 20.383 s, reply absent at source; lost requests seen at host1:eth1 28 of 195, host1:eth2 167 of 195, host2:eth1 28 of 195, host2:eth2 167 of 195, switch-a1:eth2 28 of 195, switch-a2:eth2 167 of 195, switch-b1:eth2 28 of 195, switch-b2:eth2 167 of 195; lost replies seen at host1:eth1 195 of 195, host1:eth2 0 of 195, host2:eth1 164 of 195, host2:eth2 0 of 195, switch-a1:eth2 164 of 195, switch-a2:eth2 0 of 195, switch-b1:eth2 164 of 195, switch-b2:eth2 0 of 195 |
| 8.533 | guest pause | switch-a1: QEMU reported the guest paused |
| 11.364 | host2 eth1 | eligible yes → no; between 11.164 and 11.419 s |
| 14.566 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:77:3a:03 → 00:00:00:00:00:00; between 14.365 and 14.620 s |
| 21.482 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 21.482 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.757 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 27.484 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.534 | step | Resume the same guest |
| 28.546 | guest pause | switch-a1: requesting guest resumption |
| 28.555 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.555 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.608 | guest pause | switch-a1: QEMU reported the guest running |
| 28.771 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:77:3a:03; between 28.571 and 28.836 s |
| 29.757 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.540 | recovery | lab state after switch-a1 resumed: fail |
| 37.525 | recovery | lab state after switch-a1 resumed: pass |
| 37.564 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.565 | step | Verify the original paths |
| 57.565 | state | MLAG-state sampling stopped |
| 57.565 | state | host-bond sampling stopped |
| 57.566 | steps | last step ended |
| 58.506 | state | check after the steps: pass |
| 58.506 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.506 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.506 | state | All four switches run with spanning tree off. pass |
| 58.506 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.506 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.506 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.506 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.506 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.506 | streams | measurement ended; captures wait for final replies |
| 59.024 | stopped | captures and streams stopped |
| 59.052 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.097 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.128 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.157 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.160 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
