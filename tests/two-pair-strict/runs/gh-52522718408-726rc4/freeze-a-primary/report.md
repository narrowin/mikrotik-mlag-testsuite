# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.021 s with carrier on all 3 data cables.
- The TAP interfaces counted 3 packets toward the paused guest and zero from it. They counted 790 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 56 s before the pause and 65 s after resume.
- All lab state checks passed 9.114 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 193 at one ping every 100 ms | 19.9694 to 20.176 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 193 at one ping every 100 ms | 19.9681 to 20.176 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 193 at one ping every 100 ms | 19.9694 to 20.176 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 193 at one ping every 100 ms | 19.9681 to 20.176 s | fail |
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
- switch-a1:eth1 · 262 frames (128 from 52:54:00:3c:f1:01, 134 from 52:54:00:b3:9c:01), most in 10 s: 89, from 28.3947 s (Resume the same guest), most in 1 s: 32 · pass.
- switch-a2:eth1 · 262 frames (128 from 52:54:00:3c:f1:01, 134 from 52:54:00:b3:9c:01), most in 10 s: 89, from 28.3947 s (Resume the same guest), most in 1 s: 32 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 286 frames (143 from 52:54:00:0a:bd:01, 143 from 52:54:00:c5:86:01), most in 10 s: 58, from 21.8772 s (Pause the MLAG primary of pair A), most in 1 s: 12 · pass.
- switch-b2:eth1 · 286 frames (143 from 52:54:00:0a:bd:01, 143 from 52:54:00:c5:86:01), most in 10 s: 58, from 21.8772 s (Pause the MLAG primary of pair A), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500104 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500093 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500463 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.439 | 3.561 | 214 | 165 |
| switch-a2 | ether2 | -0.439 | 3.561 | 19 | 22 |
| switch-a2 | ether3 | -0.439 | 3.561 | 44 | 44 |
| switch-a2 | ether4 | -0.439 | 3.561 | 48 | 40 |
| switch-a2 | host2 | -0.439 | 3.561 | 48 | 40 |
| switch-a2 | inter-pair | -0.439 | 3.561 | 44 | 44 |
| switch-a2 | lo | -0.439 | 3.561 | 1 | 1 |
| switch-a2 | mgmt | -0.439 | 3.561 | 216 | 165 |
| switch-b1 | ether1 | -0.438 | 3.562 | 205 | 154 |
| switch-b1 | ether2 | -0.438 | 3.562 | 25 | 21 |
| switch-b1 | ether3 | -0.438 | 3.562 | 82 | 82 |
| switch-b1 | ether4 | -0.438 | 3.562 | 86 | 77 |
| switch-b1 | host1 | -0.438 | 3.562 | 86 | 77 |
| switch-b1 | inter-pair | -0.438 | 3.562 | 82 | 82 |
| switch-b1 | lo | -0.438 | 3.562 | 1 | 1 |
| switch-b1 | mgmt | -0.438 | 3.562 | 207 | 154 |
| switch-b2 | ether1 | -0.438 | 3.562 | 220 | 161 |
| switch-b2 | ether2 | -0.438 | 3.562 | 21 | 25 |
| switch-b2 | ether3 | -0.438 | 3.562 | 44 | 44 |
| switch-b2 | ether4 | -0.438 | 3.562 | 48 | 40 |
| switch-b2 | host1 | -0.438 | 3.562 | 48 | 40 |
| switch-b2 | inter-pair | -0.438 | 3.562 | 44 | 44 |
| switch-b2 | lo | -0.438 | 3.562 | 1 | 1 |
| switch-b2 | mgmt | -0.438 | 3.562 | 222 | 161 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.561 | 7.561 | 55 | 48 |
| switch-a2 | ether2 | 3.561 | 7.561 | 10 | 11 |
| switch-a2 | ether3 | 3.561 | 7.561 | 42 | 42 |
| switch-a2 | ether4 | 3.561 | 7.561 | 42 | 42 |
| switch-a2 | host2 | 3.561 | 7.561 | 42 | 42 |
| switch-a2 | inter-pair | 3.561 | 7.561 | 42 | 42 |
| switch-a2 | mgmt | 3.561 | 7.561 | 55 | 48 |
| switch-b1 | ether1 | 3.562 | 7.562 | 57 | 50 |
| switch-b1 | ether2 | 3.562 | 7.562 | 11 | 10 |
| switch-b1 | ether3 | 3.562 | 7.562 | 80 | 83 |
| switch-b1 | ether4 | 3.562 | 7.562 | 79 | 81 |
| switch-b1 | host1 | 3.562 | 7.562 | 79 | 81 |
| switch-b1 | inter-pair | 3.562 | 7.562 | 80 | 83 |
| switch-b1 | mgmt | 3.562 | 7.562 | 57 | 50 |
| switch-b2 | ether1 | 3.562 | 7.562 | 61 | 58 |
| switch-b2 | ether2 | 3.562 | 7.562 | 10 | 11 |
| switch-b2 | ether3 | 3.562 | 7.562 | 42 | 42 |
| switch-b2 | ether4 | 3.562 | 7.562 | 42 | 42 |
| switch-b2 | host1 | 3.562 | 7.562 | 42 | 42 |
| switch-b2 | inter-pair | 3.562 | 7.562 | 42 | 42 |
| switch-b2 | mgmt | 3.562 | 7.562 | 61 | 58 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.561 | 28.061 | 310 | 256 |
| switch-a2 | ether2 | 7.561 | 28.061 | 40 | 3 |
| switch-a2 | ether3 | 7.561 | 28.061 | 369 | 210 |
| switch-a2 | ether4 | 7.561 | 28.061 | 210 | 371 |
| switch-a2 | bridge | 7.561 | 28.061 | 2 | 0 |
| switch-a2 | host2 | 7.561 | 28.061 | 216 | 381 |
| switch-a2 | inter-pair | 7.561 | 28.061 | 380 | 216 |
| switch-a2 | mgmt | 7.561 | 28.061 | 310 | 255 |
| switch-b1 | ether1 | 7.562 | 28.062 | 310 | 269 |
| switch-b1 | ether2 | 7.562 | 28.062 | 51 | 49 |
| switch-b1 | ether3 | 7.562 | 28.062 | 307 | 17 |
| switch-b1 | ether4 | 7.562 | 28.062 | 34 | 383 |
| switch-b1 | host1 | 7.562 | 28.062 | 34 | 383 |
| switch-b1 | inter-pair | 7.562 | 28.062 | 307 | 17 |
| switch-b1 | mgmt | 7.562 | 28.062 | 310 | 268 |
| switch-b2 | ether1 | 7.562 | 28.062 | 315 | 267 |
| switch-b2 | ether2 | 7.562 | 28.062 | 49 | 51 |
| switch-b2 | ether3 | 7.562 | 28.062 | 211 | 371 |
| switch-b2 | ether4 | 7.562 | 28.062 | 371 | 213 |
| switch-b2 | host1 | 7.562 | 28.062 | 371 | 213 |
| switch-b2 | inter-pair | 7.562 | 28.062 | 211 | 371 |
| switch-b2 | mgmt | 7.562 | 28.062 | 315 | 266 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.061 | 53.061 | 462 | 374 |
| switch-a2 | ether2 | 28.061 | 53.061 | 72 | 105 |
| switch-a2 | ether3 | 28.061 | 53.061 | 280 | 268 |
| switch-a2 | ether4 | 28.061 | 53.061 | 274 | 274 |
| switch-a2 | bridge | 28.061 | 53.061 | 4 | 0 |
| switch-a2 | host2 | 28.061 | 53.061 | 268 | 264 |
| switch-a2 | inter-pair | 28.061 | 53.061 | 269 | 262 |
| switch-a2 | lo | 28.061 | 53.061 | 1 | 1 |
| switch-a2 | mgmt | 28.061 | 53.061 | 464 | 376 |
| switch-b1 | ether1 | 28.062 | 53.062 | 470 | 394 |
| switch-b1 | ether2 | 28.062 | 53.062 | 71 | 70 |
| switch-b1 | ether3 | 28.062 | 53.062 | 533 | 520 |
| switch-b1 | ether4 | 28.062 | 53.062 | 523 | 531 |
| switch-b1 | host1 | 28.062 | 53.062 | 523 | 531 |
| switch-b1 | inter-pair | 28.062 | 53.062 | 533 | 520 |
| switch-b1 | lo | 28.062 | 53.062 | 1 | 1 |
| switch-b1 | mgmt | 28.062 | 53.062 | 472 | 396 |
| switch-b2 | ether1 | 28.062 | 53.062 | 470 | 389 |
| switch-b2 | ether2 | 28.062 | 53.062 | 70 | 71 |
| switch-b2 | ether3 | 28.062 | 53.062 | 267 | 278 |
| switch-b2 | ether4 | 28.062 | 53.062 | 281 | 264 |
| switch-b2 | host1 | 28.062 | 53.062 | 281 | 264 |
| switch-b2 | inter-pair | 28.062 | 53.062 | 267 | 278 |
| switch-b2 | lo | 28.062 | 53.062 | 1 | 1 |
| switch-b2 | mgmt | 28.062 | 53.062 | 472 | 391 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.061 | 57.061 | 66 | 53 |
| switch-a2 | ether2 | 53.061 | 57.061 | 9 | 9 |
| switch-a2 | ether3 | 53.061 | 57.061 | 42 | 42 |
| switch-a2 | ether4 | 53.061 | 57.061 | 42 | 41 |
| switch-a2 | host2 | 53.061 | 57.061 | 42 | 41 |
| switch-a2 | inter-pair | 53.061 | 57.061 | 42 | 42 |
| switch-a2 | mgmt | 53.061 | 57.061 | 66 | 53 |
| switch-b1 | ether1 | 53.062 | 57.062 | 65 | 49 |
| switch-b1 | ether2 | 53.062 | 57.062 | 8 | 8 |
| switch-b1 | ether3 | 53.062 | 57.062 | 80 | 79 |
| switch-b1 | ether4 | 53.062 | 57.062 | 80 | 79 |
| switch-b1 | host1 | 53.062 | 57.062 | 80 | 79 |
| switch-b1 | inter-pair | 53.062 | 57.062 | 80 | 79 |
| switch-b1 | mgmt | 53.062 | 57.062 | 65 | 49 |
| switch-b2 | ether1 | 53.062 | 57.062 | 60 | 52 |
| switch-b2 | ether2 | 53.062 | 57.062 | 8 | 8 |
| switch-b2 | ether3 | 53.062 | 57.062 | 42 | 42 |
| switch-b2 | ether4 | 53.062 | 57.062 | 42 | 41 |
| switch-b2 | host1 | 53.062 | 57.062 | 42 | 41 |
| switch-b2 | inter-pair | 53.062 | 57.062 | 42 | 42 |
| switch-b2 | mgmt | 53.062 | 57.062 | 60 | 52 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 290 samples, 0 unreachable, longest interval 0.200951 s.
- host2 · 290 samples, 0 unreachable, longest interval 0.200461 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.038 | 3.765 | 76 | 86 |
| host1 | eth2 | -0.038 | 3.765 | 40 | 48 |
| host2 | eth1 | -0.037 | 3.764 | 77 | 84 |
| host2 | eth2 | -0.037 | 3.764 | 40 | 48 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.765 | 7.967 | 87 | 86 |
| host1 | eth2 | 3.765 | 7.967 | 45 | 45 |
| host2 | eth1 | 3.764 | 7.967 | 86 | 87 |
| host2 | eth2 | 3.764 | 7.967 | 45 | 45 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.967 | 28.377 | 414 | 51 |
| host1 | eth2 | 7.967 | 28.377 | 215 | 384 |
| host2 | eth1 | 7.967 | 28.377 | 40 | 332 |
| host2 | eth2 | 7.967 | 28.377 | 383 | 216 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.377 | 53.389 | 505 | 512 |
| host1 | eth2 | 28.377 | 53.389 | 264 | 271 |
| host2 | eth1 | 28.377 | 53.389 | 505 | 514 |
| host2 | eth2 | 28.377 | 53.389 | 264 | 271 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.389 | 57.392 | 82 | 82 |
| host1 | eth2 | 53.389 | 57.392 | 43 | 43 |
| host2 | eth1 | 53.389 | 57.391 | 81 | 81 |
| host2 | eth2 | 53.389 | 57.391 | 43 | 43 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.860422 to 59.0761 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.664 | test | freeze-a-primary started in lab two-pair-strict |
| -0.928 | state | lab state before the test, try 1: pass |
| -0.889 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.860 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.824 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.773 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.771 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.439 | state | check before the steps: pass |
| -0.439 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.439 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.439 | state | All four switches run with spanning tree off. pass |
| -0.439 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.439 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.439 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.439 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.439 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.439 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.439 | state | watching host bonds on host1, host2 |
| -0.439 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.438 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.438 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.438 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0a:bd:03 |
| -0.438 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0a:bd:03 |
| -0.438 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:f1:03 |
| -0.438 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:f1:03 |
| -0.071 | capture | started at host1:bond0 |
| -0.071 | capture | started at host1:eth1 |
| -0.071 | capture | started at host1:eth2 |
| -0.071 | capture | started at host1:via-secondaries |
| -0.071 | capture | started at host2:bond0 |
| -0.071 | capture | started at host2:eth1 |
| -0.071 | capture | started at host2:eth2 |
| -0.071 | capture | started at switch-a1:eth1 |
| -0.071 | capture | started at switch-a1:eth2 |
| -0.071 | capture | started at switch-a2:eth1 |
| -0.070 | capture | started at switch-a2:eth2 |
| -0.070 | capture | started at switch-b1:eth1 |
| -0.070 | capture | started at switch-b1:eth2 |
| -0.070 | capture | started at switch-b2:eth1 |
| -0.070 | capture | started at switch-b2:eth2 |
| -0.015 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.955 | quiet window | clean |
| 3.956 | step | Baseline |
| 8.002 | state | Baseline pass |
| 8.002 | step | Pause the MLAG primary of pair A |
| 8.329 | guest pause | switch-a1: requesting a guest pause |
| 8.380 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.415 | host1-to-host2 | 193 pings lost at one ping every 100 ms, traffic stopped for 19.969 to 20.176 s, request absent at destination; lost requests seen at host1:eth1 193 of 193, host1:eth2 0 of 193, host2:eth1 161 of 193, host2:eth2 0 of 193, switch-a1:eth2 161 of 193, switch-a2:eth2 0 of 193, switch-b1:eth2 161 of 193, switch-b2:eth2 0 of 193 |
| 8.423 | host2-to-host1 | 193 pings lost at one ping every 100 ms, traffic stopped for 19.968 to 20.176 s, reply absent at source; lost requests seen at host1:eth1 26 of 193, host1:eth2 167 of 193, host2:eth1 26 of 193, host2:eth2 167 of 193, switch-a1:eth2 26 of 193, switch-a2:eth2 167 of 193, switch-b1:eth2 26 of 193, switch-b2:eth2 167 of 193; lost replies seen at host1:eth1 193 of 193, host1:eth2 0 of 193, host2:eth1 161 of 193, host2:eth2 0 of 193, switch-a1:eth2 161 of 193, switch-a2:eth2 0 of 193, switch-b1:eth2 161 of 193, switch-b2:eth2 0 of 193 |
| 11.168 | host2 eth1 | eligible yes → no; between 10.968 and 11.216 s |
| 14.170 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:3c:f1:03 → 00:00:00:00:00:00; between 13.969 and 14.225 s |
| 22.016 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.016 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.061 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.036 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.377 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:f1:03; between 28.176 and 28.433 s |
| 28.380 | step | Resume the same guest |
| 28.391 | guest pause | switch-a1: requesting guest resumption |
| 28.397 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.397 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.493 | guest pause | switch-a1: QEMU reported the guest running |
| 28.577 | host2 eth1 | aggregator 2 → 1, eligible no → yes; between 28.376 and 28.626 s |
| 29.561 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.513 | recovery | lab state after switch-a1 resumed: error |
| 37.505 | recovery | lab state after switch-a1 resumed: pass |
| 37.540 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.540 | step | Verify the original paths |
| 57.541 | state | MLAG-state sampling stopped |
| 57.541 | state | host-bond sampling stopped |
| 57.541 | steps | last step ended |
| 58.495 | state | check after the steps: pass |
| 58.495 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.495 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.495 | state | All four switches run with spanning tree off. pass |
| 58.495 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.495 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.495 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.495 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.495 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.495 | streams | measurement ended; captures wait for final replies |
| 59.012 | stopped | captures and streams stopped |
| 59.035 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.076 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.102 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.134 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.140 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
