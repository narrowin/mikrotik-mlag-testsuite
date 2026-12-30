# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.021 s with carrier on all 3 data cables.
- The TAP interfaces counted 2 packets toward the paused guest and zero from it. They counted 764 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 59 s before the pause and 68 s after resume.
- All lab state checks passed 9.042 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 198 at one ping every 100 ms | 20.487 to 20.695 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 197 at one ping every 100 ms | 20.384 to 20.592 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 198 at one ping every 100 ms | 20.487 to 20.695 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 197 at one ping every 100 ms | 20.384 to 20.592 s | fail |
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
- switch-a1:eth1 · 288 frames (126 from 52:54:00:7b:07:01, 162 from 52:54:00:d9:d6:01), most in 10 s: 113, from 28.3091 s (Pause the MLAG primary of pair A), most in 1 s: 56 · pass.
- switch-a2:eth1 · 288 frames (126 from 52:54:00:7b:07:01, 162 from 52:54:00:d9:d6:01), most in 10 s: 113, from 28.3091 s (Pause the MLAG primary of pair A), most in 1 s: 56 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 290 frames (145 from 52:54:00:43:63:01, 145 from 52:54:00:5a:c9:01), most in 10 s: 62, from 25.3189 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.
- switch-b2:eth1 · 290 frames (145 from 52:54:00:43:63:01, 145 from 52:54:00:5a:c9:01), most in 10 s: 62, from 25.3189 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500097 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500062 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500491 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.235 | 3.765 | 210 | 155 |
| switch-a2 | ether2 | -0.235 | 3.765 | 25 | 29 |
| switch-a2 | ether3 | -0.235 | 3.765 | 52 | 48 |
| switch-a2 | ether4 | -0.235 | 3.765 | 53 | 45 |
| switch-a2 | host2 | -0.235 | 3.765 | 53 | 45 |
| switch-a2 | inter-pair | -0.235 | 3.765 | 52 | 48 |
| switch-a2 | lo | -0.235 | 3.765 | 1 | 1 |
| switch-a2 | mgmt | -0.235 | 3.765 | 212 | 155 |
| switch-b1 | ether1 | -0.235 | 3.765 | 207 | 159 |
| switch-b1 | ether2 | -0.235 | 3.765 | 25 | 23 |
| switch-b1 | ether3 | -0.235 | 3.765 | 90 | 85 |
| switch-b1 | ether4 | -0.235 | 3.765 | 90 | 83 |
| switch-b1 | host1 | -0.235 | 3.765 | 90 | 83 |
| switch-b1 | inter-pair | -0.235 | 3.765 | 90 | 85 |
| switch-b1 | lo | -0.235 | 3.765 | 1 | 1 |
| switch-b1 | mgmt | -0.235 | 3.765 | 209 | 158 |
| switch-b2 | ether1 | -0.235 | 3.765 | 213 | 157 |
| switch-b2 | ether2 | -0.235 | 3.765 | 25 | 27 |
| switch-b2 | ether3 | -0.235 | 3.765 | 48 | 52 |
| switch-b2 | ether4 | -0.235 | 3.765 | 54 | 45 |
| switch-b2 | host1 | -0.235 | 3.765 | 54 | 45 |
| switch-b2 | inter-pair | -0.235 | 3.765 | 48 | 52 |
| switch-b2 | lo | -0.235 | 3.765 | 1 | 1 |
| switch-b2 | mgmt | -0.235 | 3.765 | 215 | 157 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.765 | 7.765 | 60 | 55 |
| switch-a2 | ether2 | 3.765 | 7.765 | 10 | 13 |
| switch-a2 | ether3 | 3.765 | 7.765 | 43 | 42 |
| switch-a2 | ether4 | 3.765 | 7.765 | 41 | 41 |
| switch-a2 | host2 | 3.765 | 7.765 | 41 | 41 |
| switch-a2 | inter-pair | 3.765 | 7.765 | 43 | 42 |
| switch-a2 | mgmt | 3.765 | 7.765 | 60 | 55 |
| switch-b1 | ether1 | 3.765 | 7.765 | 62 | 56 |
| switch-b1 | ether2 | 3.765 | 7.765 | 13 | 10 |
| switch-b1 | ether3 | 3.765 | 7.765 | 83 | 81 |
| switch-b1 | ether4 | 3.765 | 7.765 | 80 | 81 |
| switch-b1 | host1 | 3.765 | 7.765 | 80 | 81 |
| switch-b1 | inter-pair | 3.765 | 7.765 | 83 | 81 |
| switch-b1 | mgmt | 3.765 | 7.765 | 62 | 56 |
| switch-b2 | ether1 | 3.765 | 7.766 | 62 | 59 |
| switch-b2 | ether2 | 3.765 | 7.766 | 10 | 13 |
| switch-b2 | ether3 | 3.765 | 7.766 | 42 | 43 |
| switch-b2 | ether4 | 3.765 | 7.766 | 41 | 41 |
| switch-b2 | host1 | 3.765 | 7.766 | 41 | 41 |
| switch-b2 | inter-pair | 3.765 | 7.766 | 42 | 43 |
| switch-b2 | mgmt | 3.765 | 7.766 | 63 | 59 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.765 | 28.265 | 325 | 269 |
| switch-a2 | ether2 | 7.765 | 28.265 | 38 | 2 |
| switch-a2 | ether3 | 7.765 | 28.265 | 378 | 211 |
| switch-a2 | ether4 | 7.765 | 28.265 | 216 | 375 |
| switch-a2 | bridge | 7.765 | 28.265 | 4 | 0 |
| switch-a2 | host2 | 7.765 | 28.265 | 216 | 375 |
| switch-a2 | inter-pair | 7.765 | 28.265 | 378 | 211 |
| switch-a2 | lo | 7.765 | 28.265 | 1 | 1 |
| switch-a2 | mgmt | 7.765 | 28.265 | 326 | 269 |
| switch-b1 | ether1 | 7.765 | 28.265 | 317 | 277 |
| switch-b1 | ether2 | 7.765 | 28.265 | 50 | 53 |
| switch-b1 | ether3 | 7.765 | 28.265 | 307 | 11 |
| switch-b1 | ether4 | 7.765 | 28.265 | 29 | 381 |
| switch-b1 | host1 | 7.765 | 28.265 | 29 | 381 |
| switch-b1 | inter-pair | 7.765 | 28.265 | 307 | 11 |
| switch-b1 | mgmt | 7.765 | 28.265 | 317 | 277 |
| switch-b2 | ether1 | 7.766 | 28.265 | 325 | 283 |
| switch-b2 | ether2 | 7.766 | 28.265 | 53 | 50 |
| switch-b2 | ether3 | 7.766 | 28.265 | 211 | 379 |
| switch-b2 | ether4 | 7.766 | 28.265 | 379 | 213 |
| switch-b2 | host1 | 7.766 | 28.265 | 379 | 213 |
| switch-b2 | inter-pair | 7.766 | 28.265 | 211 | 379 |
| switch-b2 | mgmt | 7.766 | 28.265 | 324 | 282 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.265 | 53.265 | 472 | 388 |
| switch-a2 | ether2 | 28.265 | 53.265 | 95 | 97 |
| switch-a2 | ether3 | 28.265 | 53.265 | 274 | 267 |
| switch-a2 | ether4 | 28.265 | 53.265 | 269 | 273 |
| switch-a2 | bridge | 28.265 | 53.265 | 2 | 0 |
| switch-a2 | host2 | 28.265 | 53.265 | 269 | 273 |
| switch-a2 | inter-pair | 28.265 | 53.265 | 274 | 267 |
| switch-a2 | mgmt | 28.265 | 53.265 | 472 | 388 |
| switch-b1 | ether1 | 28.265 | 53.265 | 477 | 388 |
| switch-b1 | ether2 | 28.265 | 53.265 | 71 | 70 |
| switch-b1 | ether3 | 28.265 | 53.265 | 532 | 513 |
| switch-b1 | ether4 | 28.265 | 53.265 | 516 | 529 |
| switch-b1 | host1 | 28.265 | 53.265 | 516 | 529 |
| switch-b1 | inter-pair | 28.265 | 53.265 | 532 | 513 |
| switch-b1 | lo | 28.265 | 53.265 | 1 | 1 |
| switch-b1 | mgmt | 28.265 | 53.265 | 479 | 390 |
| switch-b2 | ether1 | 28.265 | 53.265 | 481 | 412 |
| switch-b2 | ether2 | 28.265 | 53.265 | 70 | 71 |
| switch-b2 | ether3 | 28.265 | 53.265 | 267 | 273 |
| switch-b2 | ether4 | 28.265 | 53.265 | 277 | 264 |
| switch-b2 | host1 | 28.265 | 53.265 | 277 | 264 |
| switch-b2 | inter-pair | 28.265 | 53.265 | 267 | 273 |
| switch-b2 | lo | 28.265 | 53.265 | 1 | 1 |
| switch-b2 | mgmt | 28.265 | 53.265 | 483 | 414 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.265 | 57.265 | 66 | 49 |
| switch-a2 | ether2 | 53.265 | 57.265 | 9 | 9 |
| switch-a2 | ether3 | 53.265 | 57.265 | 41 | 41 |
| switch-a2 | ether4 | 53.265 | 57.265 | 42 | 42 |
| switch-a2 | host2 | 53.265 | 57.265 | 42 | 42 |
| switch-a2 | inter-pair | 53.265 | 57.265 | 41 | 41 |
| switch-a2 | mgmt | 53.265 | 57.265 | 66 | 49 |
| switch-b1 | ether1 | 53.265 | 57.265 | 64 | 50 |
| switch-b1 | ether2 | 53.265 | 57.265 | 10 | 10 |
| switch-b1 | ether3 | 53.265 | 57.265 | 80 | 79 |
| switch-b1 | ether4 | 53.265 | 57.265 | 80 | 80 |
| switch-b1 | host1 | 53.265 | 57.265 | 80 | 80 |
| switch-b1 | inter-pair | 53.265 | 57.265 | 80 | 79 |
| switch-b1 | mgmt | 53.265 | 57.265 | 64 | 50 |
| switch-b2 | ether1 | 53.265 | 57.265 | 65 | 53 |
| switch-b2 | ether2 | 53.265 | 57.265 | 10 | 10 |
| switch-b2 | ether3 | 53.265 | 57.265 | 41 | 41 |
| switch-b2 | ether4 | 53.265 | 57.265 | 42 | 42 |
| switch-b2 | host1 | 53.265 | 57.265 | 42 | 42 |
| switch-b2 | inter-pair | 53.265 | 57.265 | 41 | 41 |
| switch-b2 | mgmt | 53.265 | 57.265 | 65 | 53 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 289 samples, 0 unreachable, longest interval 0.202037 s.
- host2 · 289 samples, 0 unreachable, longest interval 0.201737 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.034 | 3.770 | 76 | 79 |
| host1 | eth2 | -0.034 | 3.770 | 40 | 45 |
| host2 | eth1 | -0.034 | 3.770 | 76 | 81 |
| host2 | eth2 | -0.034 | 3.770 | 40 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.770 | 7.972 | 88 | 86 |
| host1 | eth2 | 3.770 | 7.972 | 45 | 45 |
| host2 | eth1 | 3.770 | 7.972 | 87 | 88 |
| host2 | eth2 | 3.770 | 7.972 | 45 | 44 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.972 | 28.181 | 384 | 24 |
| host1 | eth2 | 7.972 | 28.181 | 213 | 383 |
| host2 | eth1 | 7.972 | 28.181 | 36 | 5 |
| host2 | eth2 | 7.972 | 28.181 | 380 | 218 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.181 | 53.392 | 531 | 528 |
| host1 | eth2 | 28.181 | 53.392 | 266 | 276 |
| host2 | eth1 | 28.181 | 53.392 | 498 | 832 |
| host2 | eth2 | 28.181 | 53.392 | 270 | 271 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.392 | 57.394 | 82 | 81 |
| host1 | eth2 | 53.392 | 57.394 | 43 | 47 |
| host2 | eth1 | 53.392 | 57.394 | 82 | 81 |
| host2 | eth2 | 53.392 | 57.394 | 43 | 47 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.659079 to 58.9855 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.472 | test | freeze-a-primary started in lab two-pair-strict |
| -0.728 | state | lab state before the test, try 1: pass |
| -0.702 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.659 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.622 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.589 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.588 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.236 | state | check before the steps: pass |
| -0.236 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.236 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.236 | state | All four switches run with spanning tree off. pass |
| -0.236 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.236 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.236 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.236 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.236 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.235 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.235 | state | watching host bonds on host1, host2 |
| -0.235 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.235 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.235 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.234 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5a:c9:03 |
| -0.234 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5a:c9:03 |
| -0.234 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7b:07:03 |
| -0.234 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7b:07:03 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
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
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.944 | quiet window | clean |
| 3.944 | step | Baseline |
| 7.990 | state | Baseline pass |
| 7.990 | step | Pause the MLAG primary of pair A |
| 8.320 | guest pause | switch-a1: requesting a guest pause |
| 8.320 | host1-to-host2 | 198 pings lost at one ping every 100 ms, traffic stopped for 20.487 to 20.695 s, request absent at destination; lost requests seen at host1:eth1 198 of 198, host1:eth2 0 of 198, host2:eth1 163 of 198, host2:eth2 0 of 198, switch-a1:eth2 167 of 198, switch-a2:eth2 0 of 198, switch-b1:eth2 167 of 198, switch-b2:eth2 0 of 198 |
| 8.371 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.423 | host2-to-host1 | 197 pings lost at one ping every 100 ms, traffic stopped for 20.384 to 20.592 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 25 of 197, host1:eth2 170 of 197, host2:eth1 27 of 197, host2:eth2 170 of 197, switch-a1:eth2 25 of 197, switch-a2:eth2 170 of 197, switch-b1:eth2 25 of 197, switch-b2:eth2 170 of 197; lost replies seen at host1:eth1 195 of 197, host1:eth2 0 of 197, host2:eth1 164 of 197, host2:eth2 0 of 197, switch-a1:eth2 166 of 197, switch-a2:eth2 0 of 197, switch-b1:eth2 166 of 197, switch-b2:eth2 0 of 197 |
| 10.973 | host2 eth1 | eligible yes → no; between 10.773 and 11.027 s |
| 14.175 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:7b:07:03 → 00:00:00:00:00:00; between 13.974 and 14.229 s |
| 20.309 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.309 | switch-a2 log | bridge,warning "bridge" peer link down |
| 20.765 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 26.309 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.372 | step | Resume the same guest |
| 28.382 | guest pause | switch-a1: requesting guest resumption |
| 28.389 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.389 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.439 | guest pause | switch-a1: QEMU reported the guest running |
| 28.581 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7b:07:03; between 28.381 and 28.627 s |
| 28.781 | host2 eth1 | aggregator 1 → 2; between 28.581 and 28.846 s |
| 28.981 | host2 eth1 | eligible no → yes; between 28.781 and 29.046 s |
| 29.765 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.511 | recovery | lab state after switch-a1 resumed: fail |
| 37.424 | recovery | lab state after switch-a1 resumed: pass |
| 37.474 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.475 | step | Verify the original paths |
| 57.475 | state | MLAG-state sampling stopped |
| 57.475 | state | host-bond sampling stopped |
| 57.476 | steps | last step ended |
| 58.418 | state | check after the steps: pass |
| 58.418 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.418 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.418 | state | All four switches run with spanning tree off. pass |
| 58.418 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.418 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.418 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.418 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.418 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.418 | streams | measurement ended; captures wait for final replies |
| 58.935 | stopped | captures and streams stopped |
| 58.958 | switch-a1 log | script,info networka freeze-a-primary end |
| 58.985 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.010 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.037 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.037 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
