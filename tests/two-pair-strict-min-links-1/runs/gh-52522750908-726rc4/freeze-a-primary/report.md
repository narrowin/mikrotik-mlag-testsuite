# PASS — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.026 s with carrier on all 3 data cables.
- The TAP interfaces counted 1 packets toward the paused guest and zero from it. They counted 489 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 60 s before the pause and 70 s after resume.
- All lab state checks passed 9.027 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 3.01601 to 3.224 s | pass |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 30 at one ping every 100 ms | 3.01506 to 3.22763 s | pass |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208032 s | pass |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.206942 s | pass |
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

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 259 frames (133 from 52:54:00:a4:3a:01, 126 from 52:54:00:fe:8f:01), most in 10 s: 86, from 27.8144 s (Pause the MLAG primary of pair A), most in 1 s: 30 · pass.
- switch-a2:eth1 · 259 frames (133 from 52:54:00:a4:3a:01, 126 from 52:54:00:fe:8f:01), most in 10 s: 86, from 27.8144 s (Pause the MLAG primary of pair A), most in 1 s: 30 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 292 frames (146 from 52:54:00:3c:0e:01, 146 from 52:54:00:df:97:01), most in 10 s: 64, from 23.7361 s (Pause the MLAG primary of pair A), most in 1 s: 18 · pass.
- switch-b2:eth1 · 292 frames (146 from 52:54:00:3c:0e:01, 146 from 52:54:00:df:97:01), most in 10 s: 64, from 23.7361 s (Pause the MLAG primary of pair A), most in 1 s: 18 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500108 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.50054 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500199 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.301 | 3.700 | 236 | 172 |
| switch-a2 | ether2 | -0.301 | 3.700 | 47 | 64 |
| switch-a2 | ether3 | -0.301 | 3.700 | 56 | 52 |
| switch-a2 | ether4 | -0.301 | 3.700 | 55 | 49 |
| switch-a2 | host2 | -0.301 | 3.700 | 55 | 49 |
| switch-a2 | inter-pair | -0.301 | 3.700 | 56 | 52 |
| switch-a2 | lo | -0.301 | 3.700 | 1 | 1 |
| switch-a2 | mgmt | -0.301 | 3.700 | 238 | 167 |
| switch-b1 | ether1 | -0.300 | 3.701 | 207 | 165 |
| switch-b1 | ether2 | -0.300 | 3.701 | 30 | 28 |
| switch-b1 | ether3 | -0.300 | 3.701 | 91 | 85 |
| switch-b1 | ether4 | -0.300 | 3.701 | 89 | 82 |
| switch-b1 | host1 | -0.300 | 3.701 | 89 | 82 |
| switch-b1 | inter-pair | -0.300 | 3.701 | 91 | 85 |
| switch-b1 | lo | -0.300 | 3.701 | 1 | 1 |
| switch-b1 | mgmt | -0.300 | 3.701 | 209 | 165 |
| switch-b2 | ether1 | -0.300 | 3.700 | 204 | 159 |
| switch-b2 | ether2 | -0.300 | 3.700 | 30 | 38 |
| switch-b2 | ether3 | -0.300 | 3.700 | 49 | 54 |
| switch-b2 | ether4 | -0.300 | 3.700 | 54 | 46 |
| switch-b2 | host1 | -0.300 | 3.700 | 54 | 46 |
| switch-b2 | inter-pair | -0.300 | 3.700 | 49 | 54 |
| switch-b2 | lo | -0.300 | 3.700 | 1 | 1 |
| switch-b2 | mgmt | -0.300 | 3.700 | 207 | 157 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.700 | 7.700 | 59 | 57 |
| switch-a2 | ether2 | 3.700 | 7.700 | 10 | 13 |
| switch-a2 | ether3 | 3.700 | 7.700 | 43 | 42 |
| switch-a2 | ether4 | 3.700 | 7.700 | 43 | 43 |
| switch-a2 | host2 | 3.700 | 7.700 | 43 | 43 |
| switch-a2 | inter-pair | 3.700 | 7.700 | 43 | 42 |
| switch-a2 | mgmt | 3.700 | 7.700 | 59 | 57 |
| switch-b1 | ether1 | 3.701 | 7.700 | 64 | 61 |
| switch-b1 | ether2 | 3.701 | 7.700 | 13 | 10 |
| switch-b1 | ether3 | 3.701 | 7.700 | 83 | 83 |
| switch-b1 | ether4 | 3.701 | 7.700 | 82 | 84 |
| switch-b1 | host1 | 3.701 | 7.700 | 82 | 84 |
| switch-b1 | inter-pair | 3.701 | 7.700 | 83 | 83 |
| switch-b1 | mgmt | 3.701 | 7.700 | 63 | 60 |
| switch-b2 | ether1 | 3.700 | 7.700 | 62 | 54 |
| switch-b2 | ether2 | 3.700 | 7.700 | 10 | 13 |
| switch-b2 | ether3 | 3.700 | 7.700 | 42 | 43 |
| switch-b2 | ether4 | 3.700 | 7.700 | 42 | 43 |
| switch-b2 | host1 | 3.700 | 7.700 | 42 | 43 |
| switch-b2 | inter-pair | 3.700 | 7.700 | 42 | 43 |
| switch-b2 | mgmt | 3.700 | 7.700 | 61 | 54 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.700 | 28.200 | 318 | 266 |
| switch-a2 | ether2 | 7.700 | 28.200 | 41 | 2 |
| switch-a2 | ether3 | 7.700 | 28.200 | 528 | 522 |
| switch-a2 | ether4 | 7.700 | 28.200 | 527 | 524 |
| switch-a2 | bridge | 7.700 | 28.200 | 2 | 0 |
| switch-a2 | host2 | 7.700 | 28.200 | 530 | 528 |
| switch-a2 | inter-pair | 7.700 | 28.200 | 531 | 526 |
| switch-a2 | lo | 7.700 | 28.200 | 1 | 1 |
| switch-a2 | mgmt | 7.700 | 28.200 | 319 | 267 |
| switch-b1 | ether1 | 7.700 | 28.201 | 320 | 279 |
| switch-b1 | ether2 | 7.700 | 28.201 | 364 | 53 |
| switch-b1 | ether3 | 7.700 | 28.201 | 59 | 15 |
| switch-b1 | ether4 | 7.700 | 28.201 | 37 | 377 |
| switch-b1 | host1 | 7.700 | 28.201 | 37 | 377 |
| switch-b1 | inter-pair | 7.700 | 28.201 | 59 | 15 |
| switch-b1 | lo | 7.700 | 28.201 | 1 | 1 |
| switch-b1 | mgmt | 7.700 | 28.201 | 322 | 280 |
| switch-b2 | ether1 | 7.700 | 28.200 | 330 | 285 |
| switch-b2 | ether2 | 7.700 | 28.200 | 53 | 364 |
| switch-b2 | ether3 | 7.700 | 28.200 | 522 | 528 |
| switch-b2 | ether4 | 7.700 | 28.200 | 527 | 211 |
| switch-b2 | host1 | 7.700 | 28.200 | 527 | 211 |
| switch-b2 | inter-pair | 7.700 | 28.200 | 522 | 528 |
| switch-b2 | mgmt | 7.700 | 28.200 | 330 | 284 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.200 | 53.200 | 480 | 401 |
| switch-a2 | ether2 | 28.200 | 53.200 | 66 | 100 |
| switch-a2 | ether3 | 28.200 | 53.200 | 289 | 287 |
| switch-a2 | ether4 | 28.200 | 53.200 | 291 | 285 |
| switch-a2 | bridge | 28.200 | 53.200 | 4 | 0 |
| switch-a2 | host2 | 28.200 | 53.200 | 288 | 281 |
| switch-a2 | inter-pair | 28.200 | 53.200 | 286 | 283 |
| switch-a2 | mgmt | 28.200 | 53.200 | 480 | 401 |
| switch-b1 | ether1 | 28.201 | 53.201 | 482 | 431 |
| switch-b1 | ether2 | 28.201 | 53.201 | 90 | 72 |
| switch-b1 | ether3 | 28.201 | 53.201 | 482 | 517 |
| switch-b1 | ether4 | 28.201 | 53.201 | 487 | 504 |
| switch-b1 | host1 | 28.201 | 53.201 | 487 | 504 |
| switch-b1 | inter-pair | 28.201 | 53.201 | 482 | 517 |
| switch-b1 | mgmt | 28.201 | 53.201 | 481 | 430 |
| switch-b2 | ether1 | 28.200 | 53.200 | 486 | 412 |
| switch-b2 | ether2 | 28.200 | 53.200 | 72 | 90 |
| switch-b2 | ether3 | 28.200 | 53.200 | 287 | 289 |
| switch-b2 | ether4 | 28.200 | 53.200 | 293 | 264 |
| switch-b2 | host1 | 28.200 | 53.200 | 293 | 264 |
| switch-b2 | inter-pair | 28.200 | 53.200 | 287 | 289 |
| switch-b2 | lo | 28.200 | 53.200 | 1 | 1 |
| switch-b2 | mgmt | 28.200 | 53.200 | 489 | 414 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.200 | 57.200 | 67 | 53 |
| switch-a2 | ether2 | 53.200 | 57.200 | 10 | 10 |
| switch-a2 | ether3 | 53.200 | 57.200 | 43 | 43 |
| switch-a2 | ether4 | 53.200 | 57.200 | 42 | 43 |
| switch-a2 | host2 | 53.200 | 57.200 | 42 | 43 |
| switch-a2 | inter-pair | 53.200 | 57.200 | 43 | 43 |
| switch-a2 | mgmt | 53.200 | 57.200 | 67 | 53 |
| switch-b1 | ether1 | 53.201 | 57.200 | 69 | 58 |
| switch-b1 | ether2 | 53.201 | 57.200 | 10 | 10 |
| switch-b1 | ether3 | 53.201 | 57.200 | 82 | 81 |
| switch-b1 | ether4 | 53.201 | 57.200 | 82 | 82 |
| switch-b1 | host1 | 53.201 | 57.200 | 82 | 82 |
| switch-b1 | inter-pair | 53.201 | 57.200 | 82 | 81 |
| switch-b1 | mgmt | 53.201 | 57.200 | 69 | 58 |
| switch-b2 | ether1 | 53.200 | 57.200 | 67 | 54 |
| switch-b2 | ether2 | 53.200 | 57.200 | 10 | 10 |
| switch-b2 | ether3 | 53.200 | 57.200 | 43 | 43 |
| switch-b2 | ether4 | 53.200 | 57.200 | 43 | 43 |
| switch-b2 | host1 | 53.200 | 57.200 | 43 | 43 |
| switch-b2 | inter-pair | 53.200 | 57.200 | 43 | 43 |
| switch-b2 | mgmt | 53.200 | 57.200 | 66 | 54 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 290 samples, 0 unreachable, longest interval 0.200706 s.
- host2 · 290 samples, 0 unreachable, longest interval 0.200817 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.099 | 3.904 | 82 | 82 |
| host1 | eth2 | -0.099 | 3.904 | 43 | 43 |
| host2 | eth1 | -0.097 | 3.905 | 82 | 82 |
| host2 | eth2 | -0.097 | 3.905 | 43 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.904 | 7.906 | 81 | 80 |
| host1 | eth2 | 3.904 | 7.906 | 41 | 41 |
| host2 | eth1 | 3.905 | 7.907 | 80 | 81 |
| host2 | eth2 | 3.905 | 7.907 | 41 | 41 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.906 | 28.516 | 390 | 34 |
| host1 | eth2 | 7.906 | 28.516 | 218 | 554 |
| host2 | eth1 | 7.907 | 28.516 | 46 | 47 |
| host2 | eth2 | 7.907 | 28.516 | 547 | 554 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.516 | 53.527 | 506 | 505 |
| host1 | eth2 | 28.516 | 53.527 | 265 | 274 |
| host2 | eth1 | 28.516 | 53.528 | 500 | 511 |
| host2 | eth2 | 28.516 | 53.528 | 270 | 272 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.527 | 57.529 | 80 | 84 |
| host1 | eth2 | 53.527 | 57.529 | 42 | 45 |
| host2 | eth1 | 53.528 | 57.530 | 80 | 83 |
| host2 | eth2 | 53.528 | 57.530 | 42 | 46 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.721443 to 59.141 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.583 | test | freeze-a-primary started in lab two-pair-strict-min-links-1 |
| -0.791 | state | lab state before the test, try 1: pass |
| -0.752 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.721 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.683 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.645 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.639 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.301 | state | check before the steps: pass |
| -0.301 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.301 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.301 | state | All four switches run with spanning tree off. pass |
| -0.301 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.301 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.301 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.301 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.301 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.301 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.301 | state | watching host bonds on host1, host2 |
| -0.301 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.300 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.300 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.299 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.299 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.298 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fe:8f:03 |
| -0.298 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fe:8f:03 |
| -0.169 | capture | started at switch-b1:eth1 |
| -0.169 | capture | started at switch-b1:eth2 |
| -0.118 | capture | started at host1:eth1 |
| -0.118 | capture | started at host2:eth1 |
| -0.118 | capture | started at host2:eth2 |
| -0.118 | capture | started at switch-a2:eth1 |
| -0.118 | capture | started at switch-a2:eth2 |
| -0.117 | capture | started at switch-b2:eth1 |
| -0.117 | capture | started at switch-b2:eth2 |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host1:eth2 |
| -0.067 | capture | started at host1:via-secondaries |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at switch-a1:eth1 |
| -0.066 | capture | started at switch-a1:eth2 |
| -0.012 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.015 | quiet window | clean |
| 4.016 | step | Baseline |
| 8.063 | state | Baseline pass |
| 8.063 | step | Pause the MLAG primary of pair A |
| 8.479 | guest pause | switch-a1: requesting a guest pause |
| 8.509 | host1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination; lost requests seen at host1:eth1 30 of 30, host1:eth2 0 of 30, host2:eth1 30 of 30, host2:eth2 0 of 30, switch-a1:eth2 30 of 30, switch-a2:eth2 0 of 30, switch-b1:eth2 30 of 30, switch-b2:eth2 0 of 30 |
| 8.526 | host2-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.015 to 3.228 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 30, host1:eth2 2 of 30, host2:eth1 28 of 30, host2:eth2 2 of 30, switch-a1:eth2 28 of 30, switch-a2:eth2 2 of 30, switch-b1:eth2 28 of 30, switch-b2:eth2 2 of 30; lost replies seen at host1:eth1 2 of 30, host1:eth2 0 of 30, host2:eth1 2 of 30, host2:eth2 0 of 30, switch-a1:eth2 2 of 30, switch-a2:eth2 0 of 30, switch-b1:eth2 2 of 30, switch-b2:eth2 0 of 30 |
| 8.534 | guest pause | switch-a1: QEMU reported the guest paused |
| 11.309 | host2 eth1 | eligible yes → no; between 11.108 and 11.363 s |
| 11.563 | switch-b1 log | interface,info inter-pair link down |
| 14.510 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:fe:8f:03 → 00:00:00:00:00:00; between 14.309 and 14.565 s |
| 21.805 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 21.805 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.200 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 27.815 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.534 | step | Resume the same guest |
| 28.547 | guest pause | switch-a1: requesting guest resumption |
| 28.552 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.552 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.614 | guest pause | switch-a1: QEMU reported the guest running |
| 28.716 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:fe:8f:03; between 28.516 and 28.763 s |
| 28.723 | switch-b1 log | interface,info inter-pair link up |
| 28.785 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 28.802 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1; lost replies seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 28.917 | host2 eth1 | aggregator 1 → 2, eligible no → yes; between 28.716 and 28.981 s |
| 29.700 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.585 | recovery | lab state after switch-a1 resumed: error |
| 37.574 | recovery | lab state after switch-a1 resumed: pass |
| 37.617 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.617 | step | Verify the original paths |
| 57.617 | state | MLAG-state sampling stopped |
| 57.617 | state | host-bond sampling stopped |
| 57.618 | steps | last step ended |
| 58.567 | state | check after the steps: pass |
| 58.567 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.567 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.567 | state | All four switches run with spanning tree off. pass |
| 58.567 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.567 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.567 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.567 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.567 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.567 | streams | measurement ended; captures wait for final replies |
| 59.091 | stopped | captures and streams stopped |
| 59.111 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.141 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.174 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.215 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.217 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
