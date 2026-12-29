# PASS — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.019 s with carrier on all 3 data cables.
- The TAP interfaces counted 1 packets toward the paused guest and zero from it. They counted 476 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 54 s before the pause and 63 s after resume.
- All lab state checks passed 9.022 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 23 at one ping every 100 ms | 2.28797 to 2.49499 s | pass |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 23 at one ping every 100 ms | 2.29075 to 2.49498 s | pass |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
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
- switch-a1:eth1 · 289 frames (163 from 52:54:00:6f:3d:01, 126 from 52:54:00:e2:c3:01), most in 10 s: 121, from 28.3329 s (Resume the same guest), most in 1 s: 62 · pass.
- switch-a2:eth1 · 289 frames (163 from 52:54:00:6f:3d:01, 126 from 52:54:00:e2:c3:01), most in 10 s: 121, from 28.3329 s (Resume the same guest), most in 1 s: 62 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 284 frames (142 from 52:54:00:44:d7:01, 142 from 52:54:00:f7:dc:01), most in 10 s: 56, from 2.20766 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 284 frames (142 from 52:54:00:44:d7:01, 142 from 52:54:00:f7:dc:01), most in 10 s: 56, from 2.20767 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500269 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500254 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500735 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.236 | 3.764 | 199 | 152 |
| switch-a2 | ether2 | -0.236 | 3.764 | 20 | 24 |
| switch-a2 | ether3 | -0.236 | 3.764 | 46 | 45 |
| switch-a2 | ether4 | -0.236 | 3.764 | 49 | 42 |
| switch-a2 | host2 | -0.236 | 3.764 | 49 | 42 |
| switch-a2 | inter-pair | -0.236 | 3.764 | 46 | 45 |
| switch-a2 | lo | -0.236 | 3.764 | 1 | 1 |
| switch-a2 | mgmt | -0.236 | 3.764 | 201 | 152 |
| switch-b1 | ether1 | -0.236 | 3.764 | 197 | 146 |
| switch-b1 | ether2 | -0.236 | 3.764 | 27 | 23 |
| switch-b1 | ether3 | -0.236 | 3.764 | 86 | 85 |
| switch-b1 | ether4 | -0.236 | 3.764 | 89 | 81 |
| switch-b1 | host1 | -0.236 | 3.764 | 89 | 81 |
| switch-b1 | inter-pair | -0.236 | 3.764 | 86 | 85 |
| switch-b1 | lo | -0.236 | 3.764 | 1 | 1 |
| switch-b1 | mgmt | -0.236 | 3.764 | 199 | 146 |
| switch-b2 | ether1 | -0.235 | 3.765 | 200 | 152 |
| switch-b2 | ether2 | -0.235 | 3.765 | 23 | 27 |
| switch-b2 | ether3 | -0.235 | 3.765 | 46 | 46 |
| switch-b2 | ether4 | -0.235 | 3.765 | 50 | 42 |
| switch-b2 | host1 | -0.235 | 3.765 | 50 | 42 |
| switch-b2 | inter-pair | -0.235 | 3.765 | 46 | 46 |
| switch-b2 | lo | -0.235 | 3.765 | 1 | 1 |
| switch-b2 | mgmt | -0.235 | 3.765 | 202 | 152 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.764 | 7.764 | 60 | 55 |
| switch-a2 | ether2 | 3.764 | 7.764 | 9 | 12 |
| switch-a2 | ether3 | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | ether4 | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | host2 | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | inter-pair | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | mgmt | 3.764 | 7.764 | 60 | 55 |
| switch-b1 | ether1 | 3.764 | 7.764 | 62 | 52 |
| switch-b1 | ether2 | 3.764 | 7.764 | 11 | 8 |
| switch-b1 | ether3 | 3.764 | 7.764 | 82 | 81 |
| switch-b1 | ether4 | 3.764 | 7.764 | 81 | 82 |
| switch-b1 | host1 | 3.764 | 7.764 | 81 | 82 |
| switch-b1 | inter-pair | 3.764 | 7.764 | 82 | 81 |
| switch-b1 | mgmt | 3.764 | 7.764 | 63 | 52 |
| switch-b2 | ether1 | 3.765 | 7.765 | 61 | 56 |
| switch-b2 | ether2 | 3.765 | 7.765 | 8 | 11 |
| switch-b2 | ether3 | 3.765 | 7.765 | 42 | 42 |
| switch-b2 | ether4 | 3.765 | 7.765 | 42 | 42 |
| switch-b2 | host1 | 3.765 | 7.765 | 42 | 42 |
| switch-b2 | inter-pair | 3.765 | 7.765 | 42 | 42 |
| switch-b2 | mgmt | 3.765 | 7.765 | 61 | 56 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.764 | 28.264 | 316 | 267 |
| switch-a2 | ether2 | 7.764 | 28.264 | 39 | 0 |
| switch-a2 | ether3 | 7.764 | 28.264 | 546 | 541 |
| switch-a2 | ether4 | 7.764 | 28.264 | 541 | 547 |
| switch-a2 | bridge | 7.764 | 28.264 | 2 | 0 |
| switch-a2 | host2 | 7.764 | 28.264 | 541 | 547 |
| switch-a2 | inter-pair | 7.764 | 28.264 | 546 | 541 |
| switch-a2 | mgmt | 7.764 | 28.264 | 316 | 265 |
| switch-b1 | ether1 | 7.764 | 28.264 | 315 | 267 |
| switch-b1 | ether2 | 7.764 | 28.264 | 379 | 49 |
| switch-b1 | ether3 | 7.764 | 28.264 | 46 | 10 |
| switch-b1 | ether4 | 7.764 | 28.264 | 28 | 389 |
| switch-b1 | host1 | 7.764 | 28.264 | 28 | 389 |
| switch-b1 | inter-pair | 7.764 | 28.264 | 46 | 10 |
| switch-b1 | mgmt | 7.764 | 28.264 | 315 | 266 |
| switch-b2 | ether1 | 7.765 | 28.265 | 316 | 282 |
| switch-b2 | ether2 | 7.765 | 28.265 | 49 | 380 |
| switch-b2 | ether3 | 7.765 | 28.265 | 543 | 548 |
| switch-b2 | ether4 | 7.765 | 28.265 | 548 | 212 |
| switch-b2 | host1 | 7.765 | 28.265 | 548 | 212 |
| switch-b2 | inter-pair | 7.765 | 28.265 | 543 | 548 |
| switch-b2 | mgmt | 7.765 | 28.265 | 316 | 281 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.264 | 53.264 | 467 | 370 |
| switch-a2 | ether2 | 28.264 | 53.264 | 103 | 99 |
| switch-a2 | ether3 | 28.264 | 53.264 | 281 | 281 |
| switch-a2 | ether4 | 28.264 | 53.264 | 286 | 278 |
| switch-a2 | bridge | 28.264 | 53.264 | 4 | 0 |
| switch-a2 | host2 | 28.264 | 53.264 | 286 | 278 |
| switch-a2 | inter-pair | 28.264 | 53.264 | 281 | 281 |
| switch-a2 | lo | 28.264 | 53.264 | 1 | 1 |
| switch-a2 | mgmt | 28.264 | 53.264 | 468 | 372 |
| switch-b1 | ether1 | 28.264 | 53.264 | 452 | 370 |
| switch-b1 | ether2 | 28.264 | 53.264 | 77 | 67 |
| switch-b1 | ether3 | 28.264 | 53.264 | 496 | 508 |
| switch-b1 | ether4 | 28.264 | 53.264 | 496 | 505 |
| switch-b1 | host1 | 28.264 | 53.264 | 496 | 505 |
| switch-b1 | inter-pair | 28.264 | 53.264 | 496 | 508 |
| switch-b1 | lo | 28.264 | 53.264 | 1 | 1 |
| switch-b1 | mgmt | 28.264 | 53.264 | 452 | 371 |
| switch-b2 | ether1 | 28.265 | 53.265 | 461 | 405 |
| switch-b2 | ether2 | 28.265 | 53.265 | 67 | 76 |
| switch-b2 | ether3 | 28.265 | 53.265 | 279 | 279 |
| switch-b2 | ether4 | 28.265 | 53.265 | 283 | 264 |
| switch-b2 | host1 | 28.265 | 53.265 | 283 | 264 |
| switch-b2 | inter-pair | 28.265 | 53.265 | 279 | 279 |
| switch-b2 | lo | 28.265 | 53.265 | 1 | 1 |
| switch-b2 | mgmt | 28.265 | 53.265 | 463 | 407 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.264 | 57.264 | 64 | 47 |
| switch-a2 | ether2 | 53.264 | 57.264 | 9 | 14 |
| switch-a2 | ether3 | 53.264 | 57.264 | 41 | 42 |
| switch-a2 | ether4 | 53.264 | 57.264 | 42 | 42 |
| switch-a2 | host2 | 53.264 | 57.264 | 42 | 42 |
| switch-a2 | inter-pair | 53.264 | 57.264 | 41 | 42 |
| switch-a2 | mgmt | 53.264 | 57.264 | 64 | 47 |
| switch-b1 | ether1 | 53.264 | 57.264 | 64 | 54 |
| switch-b1 | ether2 | 53.264 | 57.264 | 13 | 8 |
| switch-b1 | ether3 | 53.264 | 57.264 | 80 | 85 |
| switch-b1 | ether4 | 53.264 | 57.264 | 84 | 81 |
| switch-b1 | host1 | 53.264 | 57.264 | 84 | 81 |
| switch-b1 | inter-pair | 53.264 | 57.264 | 80 | 85 |
| switch-b1 | mgmt | 53.264 | 57.264 | 64 | 54 |
| switch-b2 | ether1 | 53.265 | 57.265 | 64 | 55 |
| switch-b2 | ether2 | 53.265 | 57.265 | 8 | 13 |
| switch-b2 | ether3 | 53.265 | 57.265 | 42 | 41 |
| switch-b2 | ether4 | 53.265 | 57.265 | 42 | 42 |
| switch-b2 | host1 | 53.265 | 57.265 | 42 | 42 |
| switch-b2 | inter-pair | 53.265 | 57.265 | 42 | 41 |
| switch-b2 | mgmt | 53.265 | 57.265 | 64 | 55 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 289 samples, 0 unreachable, longest interval 0.20038 s.
- host2 · 289 samples, 0 unreachable, longest interval 0.200645 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.035 | 3.766 | 75 | 85 |
| host1 | eth2 | -0.035 | 3.766 | 39 | 48 |
| host2 | eth1 | -0.034 | 3.767 | 75 | 85 |
| host2 | eth2 | -0.034 | 3.767 | 39 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.766 | 7.768 | 84 | 82 |
| host1 | eth2 | 3.766 | 7.768 | 43 | 42 |
| host2 | eth1 | 3.767 | 7.769 | 83 | 83 |
| host2 | eth2 | 3.767 | 7.769 | 43 | 43 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.768 | 28.177 | 397 | 27 |
| host1 | eth2 | 7.768 | 28.177 | 216 | 560 |
| host2 | eth1 | 7.769 | 28.177 | 31 | 8 |
| host2 | eth2 | 7.769 | 28.177 | 561 | 555 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.177 | 53.389 | 508 | 512 |
| host1 | eth2 | 28.177 | 53.389 | 266 | 277 |
| host2 | eth1 | 28.177 | 53.389 | 505 | 542 |
| host2 | eth2 | 28.177 | 53.389 | 270 | 278 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.389 | 57.391 | 84 | 82 |
| host1 | eth2 | 53.389 | 57.391 | 43 | 42 |
| host2 | eth1 | 53.389 | 57.391 | 82 | 84 |
| host2 | eth2 | 53.389 | 57.391 | 43 | 42 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.655362 to 58.9966 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.446 | test | freeze-a-primary started in lab two-pair-strict-min-links-1 |
| -0.721 | state | lab state before the test, try 1: pass |
| -0.692 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.655 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.606 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.572 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.571 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.237 | state | check before the steps: pass |
| -0.237 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.237 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.237 | state | All four switches run with spanning tree off. pass |
| -0.237 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.237 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.237 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.237 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.237 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.236 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.236 | state | watching host bonds on host1, host2 |
| -0.236 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.236 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.235 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:d7:03 |
| -0.235 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:d7:03 |
| -0.235 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.234 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:c3:03 |
| -0.234 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:c3:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.920 | quiet window | clean |
| 3.920 | step | Baseline |
| 7.966 | state | Baseline pass |
| 7.966 | step | Pause the MLAG primary of pair A |
| 8.271 | guest pause | switch-a1: requesting a guest pause |
| 8.310 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.495 s, request absent at destination; lost requests seen at host1:eth1 23 of 23, host1:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23, switch-a1:eth2 23 of 23, switch-a2:eth2 0 of 23, switch-b1:eth2 23 of 23, switch-b2:eth2 0 of 23 |
| 8.315 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.291 to 2.495 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 23, host1:eth2 6 of 23, host2:eth1 17 of 23, host2:eth2 6 of 23, switch-a1:eth2 17 of 23, switch-a2:eth2 6 of 23, switch-b1:eth2 17 of 23, switch-b2:eth2 6 of 23; lost replies seen at host1:eth1 6 of 23, host1:eth2 0 of 23, host2:eth1 6 of 23, host2:eth2 0 of 23, switch-a1:eth2 6 of 23, switch-a2:eth2 0 of 23, switch-b1:eth2 6 of 23, switch-b2:eth2 0 of 23 |
| 8.322 | guest pause | switch-a1: QEMU reported the guest paused |
| 10.170 | host2 eth1 | eligible yes → no; between 9.969 and 10.234 s |
| 10.637 | switch-b1 log | interface,info inter-pair link down |
| 13.171 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:e2:c3:03 → 00:00:00:00:00:00; between 12.970 and 13.235 s |
| 22.568 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.568 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.764 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.323 | step | Resume the same guest |
| 28.331 | guest pause | switch-a1: requesting guest resumption |
| 28.335 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.335 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.377 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:e2:c3:03; between 28.177 and 28.442 s |
| 28.390 | guest pause | switch-a1: QEMU reported the guest running |
| 28.457 | switch-b1 log | interface,info inter-pair link up |
| 28.564 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.577 | host2 eth1 | aggregator 2 → 1, eligible no → yes; between 28.377 and 28.631 s |
| 29.764 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.345 | recovery | lab state after switch-a1 resumed: error |
| 37.354 | recovery | lab state after switch-a1 resumed: pass |
| 37.398 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.398 | step | Verify the original paths |
| 57.399 | state | MLAG-state sampling stopped |
| 57.455 | state | host-bond sampling stopped |
| 57.456 | steps | last step ended |
| 58.409 | state | check after the steps: pass |
| 58.409 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.409 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.409 | state | All four switches run with spanning tree off. pass |
| 58.409 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.409 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.409 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.409 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.409 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.409 | streams | measurement ended; captures wait for final replies |
| 58.932 | stopped | captures and streams stopped |
| 58.970 | switch-a1 log | script,info networka freeze-a-primary end |
| 58.997 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.028 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.053 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.056 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
