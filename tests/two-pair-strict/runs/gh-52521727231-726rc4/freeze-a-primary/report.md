# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.025 s with carrier on all 3 data cables.
- The TAP interfaces counted 1 packets toward the paused guest and zero from it. They counted 760 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 60 s before the pause and 69 s after resume.
- All lab state checks passed 8.900 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 195 at one ping every 100 ms | 20.1792 to 20.385 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 195 at one ping every 100 ms | 20.1792 to 20.384 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 195 at one ping every 100 ms | 20.1792 to 20.385 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 195 at one ping every 100 ms | 20.1792 to 20.384 s | fail |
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
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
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
- switch-a1:eth1 · 281 frames (123 from 52:54:00:01:fc:01, 158 from 52:54:00:03:3f:01), most in 10 s: 109, from 28.3951 s (Pause the MLAG primary of pair A), most in 1 s: 54 · pass.
- switch-a2:eth1 · 281 frames (123 from 52:54:00:01:fc:01, 158 from 52:54:00:03:3f:01), most in 10 s: 109, from 28.3951 s (Pause the MLAG primary of pair A), most in 1 s: 54 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 284 frames (142 from 52:54:00:6b:6b:01, 142 from 52:54:00:d2:70:01), most in 10 s: 56, from 18.6956 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.
- switch-b2:eth1 · 284 frames (142 from 52:54:00:6b:6b:01, 142 from 52:54:00:d2:70:01), most in 10 s: 56, from 18.6956 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500096 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500717 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500503 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.250 | 3.750 | 213 | 160 |
| switch-a2 | ether2 | -0.250 | 3.750 | 26 | 29 |
| switch-a2 | ether3 | -0.250 | 3.750 | 50 | 50 |
| switch-a2 | ether4 | -0.250 | 3.750 | 55 | 46 |
| switch-a2 | host2 | -0.250 | 3.750 | 55 | 46 |
| switch-a2 | inter-pair | -0.250 | 3.750 | 50 | 50 |
| switch-a2 | lo | -0.250 | 3.750 | 1 | 1 |
| switch-a2 | mgmt | -0.250 | 3.750 | 215 | 160 |
| switch-b1 | ether1 | -0.250 | 3.750 | 199 | 160 |
| switch-b1 | ether2 | -0.250 | 3.750 | 49 | 32 |
| switch-b1 | ether3 | -0.250 | 3.750 | 100 | 94 |
| switch-b1 | ether4 | -0.250 | 3.750 | 98 | 97 |
| switch-b1 | host1 | -0.250 | 3.750 | 98 | 97 |
| switch-b1 | inter-pair | -0.250 | 3.750 | 100 | 94 |
| switch-b1 | lo | -0.250 | 3.750 | 1 | 1 |
| switch-b1 | mgmt | -0.250 | 3.750 | 201 | 156 |
| switch-b2 | ether1 | -0.249 | 3.751 | 205 | 166 |
| switch-b2 | ether2 | -0.249 | 3.751 | 34 | 52 |
| switch-b2 | ether3 | -0.249 | 3.751 | 52 | 52 |
| switch-b2 | ether4 | -0.249 | 3.751 | 56 | 49 |
| switch-b2 | host1 | -0.249 | 3.751 | 56 | 49 |
| switch-b2 | inter-pair | -0.249 | 3.751 | 52 | 52 |
| switch-b2 | lo | -0.249 | 3.751 | 1 | 1 |
| switch-b2 | mgmt | -0.249 | 3.751 | 208 | 161 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.750 | 7.750 | 63 | 58 |
| switch-a2 | ether2 | 3.750 | 7.750 | 10 | 12 |
| switch-a2 | ether3 | 3.750 | 7.750 | 42 | 41 |
| switch-a2 | ether4 | 3.750 | 7.750 | 42 | 42 |
| switch-a2 | host2 | 3.750 | 7.750 | 42 | 42 |
| switch-a2 | inter-pair | 3.750 | 7.750 | 42 | 41 |
| switch-a2 | mgmt | 3.750 | 7.750 | 63 | 58 |
| switch-b1 | ether1 | 3.750 | 7.750 | 48 | 42 |
| switch-b1 | ether2 | 3.750 | 7.750 | 7 | 6 |
| switch-b1 | ether3 | 3.750 | 7.750 | 60 | 62 |
| switch-b1 | ether4 | 3.750 | 7.750 | 62 | 61 |
| switch-b1 | host1 | 3.750 | 7.750 | 80 | 81 |
| switch-b1 | inter-pair | 3.750 | 7.750 | 80 | 81 |
| switch-b1 | mgmt | 3.750 | 7.750 | 64 | 56 |
| switch-b2 | ether1 | 3.751 | 7.751 | 60 | 54 |
| switch-b2 | ether2 | 3.751 | 7.751 | 10 | 12 |
| switch-b2 | ether3 | 3.751 | 7.751 | 41 | 42 |
| switch-b2 | ether4 | 3.751 | 7.751 | 41 | 42 |
| switch-b2 | host1 | 3.751 | 7.751 | 41 | 42 |
| switch-b2 | inter-pair | 3.751 | 7.751 | 41 | 42 |
| switch-b2 | mgmt | 3.751 | 7.751 | 59 | 54 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.750 | 28.250 | 327 | 288 |
| switch-a2 | ether2 | 7.750 | 28.250 | 41 | 3 |
| switch-a2 | ether3 | 7.750 | 28.250 | 380 | 215 |
| switch-a2 | ether4 | 7.750 | 28.250 | 219 | 376 |
| switch-a2 | bridge | 7.750 | 28.250 | 4 | 0 |
| switch-a2 | host2 | 7.750 | 28.250 | 219 | 376 |
| switch-a2 | inter-pair | 7.750 | 28.250 | 380 | 215 |
| switch-a2 | lo | 7.750 | 28.250 | 1 | 1 |
| switch-a2 | mgmt | 7.750 | 28.250 | 328 | 288 |
| switch-b1 | ether1 | 7.750 | 28.250 | 342 | 297 |
| switch-b1 | ether2 | 7.750 | 28.250 | 56 | 61 |
| switch-b1 | ether3 | 7.750 | 28.250 | 331 | 33 |
| switch-b1 | ether4 | 7.750 | 28.250 | 51 | 407 |
| switch-b1 | host1 | 7.750 | 28.250 | 33 | 387 |
| switch-b1 | inter-pair | 7.750 | 28.250 | 311 | 14 |
| switch-b1 | mgmt | 7.750 | 28.250 | 326 | 282 |
| switch-b2 | ether1 | 7.751 | 28.251 | 326 | 285 |
| switch-b2 | ether2 | 7.751 | 28.251 | 57 | 51 |
| switch-b2 | ether3 | 7.751 | 28.251 | 215 | 380 |
| switch-b2 | ether4 | 7.751 | 28.251 | 385 | 211 |
| switch-b2 | host1 | 7.751 | 28.251 | 385 | 211 |
| switch-b2 | inter-pair | 7.751 | 28.251 | 215 | 380 |
| switch-b2 | lo | 7.751 | 28.251 | 1 | 1 |
| switch-b2 | mgmt | 7.751 | 28.251 | 328 | 287 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.250 | 53.250 | 478 | 417 |
| switch-a2 | ether2 | 28.250 | 53.250 | 90 | 95 |
| switch-a2 | ether3 | 28.250 | 53.250 | 276 | 264 |
| switch-a2 | ether4 | 28.250 | 53.250 | 264 | 275 |
| switch-a2 | bridge | 28.250 | 53.250 | 2 | 0 |
| switch-a2 | host2 | 28.250 | 53.250 | 264 | 275 |
| switch-a2 | inter-pair | 28.250 | 53.250 | 276 | 264 |
| switch-a2 | mgmt | 28.250 | 53.250 | 478 | 417 |
| switch-b1 | ether1 | 28.250 | 53.250 | 489 | 414 |
| switch-b1 | ether2 | 28.250 | 53.250 | 68 | 61 |
| switch-b1 | ether3 | 28.250 | 53.250 | 527 | 511 |
| switch-b1 | ether4 | 28.250 | 53.250 | 514 | 525 |
| switch-b1 | host1 | 28.250 | 53.250 | 514 | 525 |
| switch-b1 | inter-pair | 28.250 | 53.250 | 527 | 511 |
| switch-b1 | lo | 28.250 | 53.250 | 1 | 1 |
| switch-b1 | mgmt | 28.250 | 53.250 | 491 | 416 |
| switch-b2 | ether1 | 28.251 | 53.251 | 487 | 432 |
| switch-b2 | ether2 | 28.251 | 53.251 | 61 | 68 |
| switch-b2 | ether3 | 28.251 | 53.251 | 264 | 276 |
| switch-b2 | ether4 | 28.251 | 53.251 | 274 | 265 |
| switch-b2 | host1 | 28.251 | 53.251 | 274 | 265 |
| switch-b2 | inter-pair | 28.251 | 53.251 | 264 | 276 |
| switch-b2 | mgmt | 28.251 | 53.251 | 487 | 432 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.250 | 57.250 | 67 | 48 |
| switch-a2 | ether2 | 53.250 | 57.250 | 10 | 11 |
| switch-a2 | ether3 | 53.250 | 57.250 | 41 | 42 |
| switch-a2 | ether4 | 53.250 | 57.250 | 42 | 42 |
| switch-a2 | host2 | 53.250 | 57.250 | 42 | 42 |
| switch-a2 | inter-pair | 53.250 | 57.250 | 41 | 42 |
| switch-a2 | mgmt | 53.250 | 57.250 | 67 | 48 |
| switch-b1 | ether1 | 53.250 | 57.250 | 65 | 52 |
| switch-b1 | ether2 | 53.250 | 57.250 | 9 | 8 |
| switch-b1 | ether3 | 53.250 | 57.250 | 81 | 80 |
| switch-b1 | ether4 | 53.250 | 57.250 | 80 | 81 |
| switch-b1 | host1 | 53.250 | 57.250 | 80 | 81 |
| switch-b1 | inter-pair | 53.250 | 57.250 | 81 | 80 |
| switch-b1 | mgmt | 53.250 | 57.250 | 65 | 52 |
| switch-b2 | ether1 | 53.251 | 57.251 | 66 | 56 |
| switch-b2 | ether2 | 53.251 | 57.251 | 8 | 9 |
| switch-b2 | ether3 | 53.251 | 57.251 | 42 | 41 |
| switch-b2 | ether4 | 53.251 | 57.251 | 42 | 42 |
| switch-b2 | host1 | 53.251 | 57.251 | 42 | 42 |
| switch-b2 | inter-pair | 53.251 | 57.251 | 42 | 41 |
| switch-b2 | mgmt | 53.251 | 57.251 | 66 | 56 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 289 samples, 0 unreachable, longest interval 0.200545 s.
- host2 · 289 samples, 0 unreachable, longest interval 0.201418 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.049 | 3.953 | 80 | 82 |
| host1 | eth2 | -0.049 | 3.953 | 42 | 41 |
| host2 | eth1 | -0.048 | 3.954 | 80 | 86 |
| host2 | eth2 | -0.048 | 3.954 | 43 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.953 | 7.955 | 83 | 83 |
| host1 | eth2 | 3.953 | 7.955 | 42 | 42 |
| host2 | eth1 | 3.954 | 7.957 | 83 | 83 |
| host2 | eth2 | 3.954 | 7.957 | 43 | 43 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.955 | 28.366 | 393 | 26 |
| host1 | eth2 | 7.955 | 28.366 | 216 | 396 |
| host2 | eth1 | 7.957 | 28.366 | 35 | 9 |
| host2 | eth2 | 7.957 | 28.366 | 387 | 223 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.366 | 53.377 | 527 | 528 |
| host1 | eth2 | 28.366 | 53.377 | 265 | 267 |
| host2 | eth1 | 28.366 | 53.377 | 500 | 835 |
| host2 | eth2 | 28.366 | 53.377 | 268 | 264 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.377 | 57.378 | 81 | 81 |
| host1 | eth2 | 53.377 | 57.378 | 42 | 47 |
| host2 | eth1 | 53.377 | 57.379 | 81 | 83 |
| host2 | eth2 | 53.377 | 57.379 | 42 | 48 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.659928 to 59.0184 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.519 | test | freeze-a-primary started in lab two-pair-strict |
| -0.716 | state | lab state before the test, try 1: pass |
| -0.687 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.660 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.635 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.605 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.600 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.251 | state | check before the steps: pass |
| -0.251 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.251 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.251 | state | All four switches run with spanning tree off. pass |
| -0.251 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.251 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.251 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.251 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.251 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.251 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.250 | state | watching host bonds on host1, host2 |
| -0.250 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.250 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.249 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.249 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d2:70:03 |
| -0.249 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d2:70:03 |
| -0.248 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:fc:03 |
| -0.248 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:fc:03 |
| -0.117 | capture | started at host1:eth2 |
| -0.117 | capture | started at host1:via-secondaries |
| -0.117 | capture | started at switch-a1:eth1 |
| -0.116 | capture | started at switch-a2:eth1 |
| -0.116 | capture | started at switch-b1:eth2 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch-a1:eth2 |
| -0.066 | capture | started at switch-a2:eth2 |
| -0.066 | capture | started at switch-b1:eth1 |
| -0.065 | capture | started at switch-b2:eth1 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.018 | quiet window | clean |
| 4.018 | step | Baseline |
| 8.065 | state | Baseline pass |
| 8.065 | step | Pause the MLAG primary of pair A |
| 8.467 | guest pause | switch-a1: requesting a guest pause |
| 8.511 | host2-to-host1 | 195 pings lost at one ping every 100 ms, traffic stopped for 20.179 to 20.384 s, reply absent at source; lost requests seen at host1:eth1 21 of 195, host1:eth2 174 of 195, host2:eth1 21 of 195, host2:eth2 174 of 195, switch-a1:eth2 21 of 195, switch-a2:eth2 174 of 195, switch-b1:eth2 21 of 195, switch-b2:eth2 174 of 195; lost replies seen at host1:eth1 195 of 195, host1:eth2 0 of 195, host2:eth1 163 of 195, host2:eth2 0 of 195, switch-a1:eth2 163 of 195, switch-a2:eth2 0 of 195, switch-b1:eth2 163 of 195, switch-b2:eth2 0 of 195 |
| 8.511 | host1-to-host2 | 195 pings lost at one ping every 100 ms, traffic stopped for 20.179 to 20.385 s, request absent at destination; lost requests seen at host1:eth1 195 of 195, host1:eth2 0 of 195, host2:eth1 163 of 195, host2:eth2 0 of 195, switch-a1:eth2 163 of 195, switch-a2:eth2 0 of 195, switch-b1:eth2 163 of 195, switch-b2:eth2 0 of 195 |
| 8.523 | guest pause | switch-a1: QEMU reported the guest paused |
| 10.758 | host2 eth1 | eligible yes → no; between 10.558 and 10.807 s |
| 13.759 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:01:fc:03 → 00:00:00:00:00:00; between 13.559 and 13.806 s |
| 19.385 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 19.385 | switch-a2 log | bridge,warning "bridge" peer link down |
| 19.750 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 25.387 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.523 | step | Resume the same guest |
| 28.534 | guest pause | switch-a1: requesting guest resumption |
| 28.543 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.543 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.597 | guest pause | switch-a1: QEMU reported the guest running |
| 28.766 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:01:fc:03; between 28.566 and 28.822 s |
| 29.750 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.518 | recovery | lab state after switch-a1 resumed: error |
| 37.435 | recovery | lab state after switch-a1 resumed: pass |
| 37.482 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.482 | step | Verify the original paths |
| 57.483 | state | MLAG-state sampling stopped |
| 57.483 | state | host-bond sampling stopped |
| 57.483 | steps | last step ended |
| 58.434 | state | check after the steps: pass |
| 58.434 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.434 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.434 | state | All four switches run with spanning tree off. pass |
| 58.434 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.434 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.434 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.434 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.434 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.434 | streams | measurement ended; captures wait for final replies |
| 58.951 | stopped | captures and streams stopped |
| 58.986 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.018 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.049 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.085 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.086 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
