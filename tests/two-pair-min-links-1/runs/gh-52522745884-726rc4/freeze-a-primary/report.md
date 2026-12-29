# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.028 s with carrier on all 3 data cables.
- The TAP interfaces counted 1 packets toward the paused guest and zero from it. They counted 784 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 59 s before the pause and 69 s after resume.
- All lab state checks passed 9.102 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 195 at one ping every 100 ms | 20.176 to 20.385 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.279 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 195 at one ping every 100 ms | 20.176 to 20.385 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.279 s | fail |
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
- switch-a1:eth1 · 263 frames (135 from 52:54:00:47:6d:01, 128 from 52:54:00:ba:a5:01), most in 10 s: 88, from 28.3381 s (Pause the MLAG primary of pair A), most in 1 s: 31 · pass.
- switch-a2:eth1 · 263 frames (135 from 52:54:00:47:6d:01, 128 from 52:54:00:ba:a5:01), most in 10 s: 88, from 28.3381 s (Pause the MLAG primary of pair A), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 290 frames (145 from 52:54:00:43:2b:01, 145 from 52:54:00:c3:18:01), most in 10 s: 58, from 13.6687 s (Pause the MLAG primary of pair A), most in 1 s: 18 · pass.
- switch-b2:eth1 · 290 frames (145 from 52:54:00:43:2b:01, 145 from 52:54:00:c3:18:01), most in 10 s: 58, from 13.6687 s (Pause the MLAG primary of pair A), most in 1 s: 18 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 117 samples, 0 unreachable, longest interval 0.500092 s.
- switch-b1 · 117 samples, 0 unreachable, longest interval 0.500417 s.
- switch-b2 · 117 samples, 0 unreachable, longest interval 0.500516 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.297 | 3.703 | 234 | 177 |
| switch-a2 | ether2 | -0.297 | 3.703 | 33 | 43 |
| switch-a2 | ether3 | -0.297 | 3.703 | 52 | 51 |
| switch-a2 | ether4 | -0.297 | 3.703 | 56 | 48 |
| switch-a2 | host2 | -0.297 | 3.703 | 56 | 48 |
| switch-a2 | inter-pair | -0.297 | 3.703 | 52 | 51 |
| switch-a2 | lo | -0.297 | 3.703 | 1 | 1 |
| switch-a2 | mgmt | -0.297 | 3.703 | 236 | 173 |
| switch-b1 | ether1 | -0.297 | 3.703 | 213 | 163 |
| switch-b1 | ether2 | -0.297 | 3.703 | 40 | 33 |
| switch-b1 | ether3 | -0.297 | 3.703 | 91 | 88 |
| switch-b1 | ether4 | -0.297 | 3.703 | 92 | 88 |
| switch-b1 | host1 | -0.297 | 3.703 | 92 | 88 |
| switch-b1 | inter-pair | -0.297 | 3.703 | 91 | 88 |
| switch-b1 | lo | -0.297 | 3.703 | 1 | 1 |
| switch-b1 | mgmt | -0.297 | 3.703 | 215 | 161 |
| switch-b2 | ether1 | -0.296 | 3.704 | 207 | 163 |
| switch-b2 | ether2 | -0.296 | 3.704 | 33 | 35 |
| switch-b2 | ether3 | -0.296 | 3.704 | 50 | 50 |
| switch-b2 | ether4 | -0.296 | 3.704 | 56 | 45 |
| switch-b2 | host1 | -0.296 | 3.704 | 56 | 45 |
| switch-b2 | inter-pair | -0.296 | 3.704 | 50 | 50 |
| switch-b2 | lo | -0.296 | 3.704 | 1 | 1 |
| switch-b2 | mgmt | -0.296 | 3.704 | 209 | 162 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.703 | 7.703 | 57 | 54 |
| switch-a2 | ether2 | 3.703 | 7.703 | 10 | 13 |
| switch-a2 | ether3 | 3.703 | 7.703 | 43 | 42 |
| switch-a2 | ether4 | 3.703 | 7.703 | 42 | 43 |
| switch-a2 | host2 | 3.703 | 7.703 | 42 | 43 |
| switch-a2 | inter-pair | 3.703 | 7.703 | 43 | 42 |
| switch-a2 | mgmt | 3.703 | 7.703 | 57 | 54 |
| switch-b1 | ether1 | 3.703 | 7.703 | 64 | 59 |
| switch-b1 | ether2 | 3.703 | 7.703 | 11 | 8 |
| switch-b1 | ether3 | 3.703 | 7.703 | 83 | 82 |
| switch-b1 | ether4 | 3.703 | 7.703 | 83 | 84 |
| switch-b1 | host1 | 3.703 | 7.703 | 83 | 84 |
| switch-b1 | inter-pair | 3.703 | 7.703 | 83 | 82 |
| switch-b1 | mgmt | 3.703 | 7.703 | 64 | 59 |
| switch-b2 | ether1 | 3.704 | 7.704 | 64 | 61 |
| switch-b2 | ether2 | 3.704 | 7.704 | 8 | 11 |
| switch-b2 | ether3 | 3.704 | 7.704 | 42 | 43 |
| switch-b2 | ether4 | 3.704 | 7.704 | 42 | 43 |
| switch-b2 | host1 | 3.704 | 7.704 | 42 | 43 |
| switch-b2 | inter-pair | 3.704 | 7.704 | 42 | 43 |
| switch-b2 | mgmt | 3.704 | 7.704 | 64 | 61 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.703 | 28.203 | 321 | 276 |
| switch-a2 | ether2 | 7.703 | 28.203 | 38 | 2 |
| switch-a2 | ether3 | 7.703 | 28.203 | 374 | 210 |
| switch-a2 | ether4 | 7.703 | 28.203 | 215 | 370 |
| switch-a2 | bridge | 7.703 | 28.203 | 2 | 0 |
| switch-a2 | host2 | 7.703 | 28.203 | 215 | 370 |
| switch-a2 | inter-pair | 7.703 | 28.203 | 374 | 210 |
| switch-a2 | lo | 7.703 | 28.203 | 1 | 1 |
| switch-a2 | mgmt | 7.703 | 28.203 | 322 | 277 |
| switch-b1 | ether1 | 7.703 | 28.203 | 324 | 290 |
| switch-b1 | ether2 | 7.703 | 28.203 | 51 | 54 |
| switch-b1 | ether3 | 7.703 | 28.203 | 303 | 15 |
| switch-b1 | ether4 | 7.703 | 28.203 | 32 | 378 |
| switch-b1 | host1 | 7.703 | 28.203 | 32 | 378 |
| switch-b1 | inter-pair | 7.703 | 28.203 | 303 | 15 |
| switch-b1 | mgmt | 7.703 | 28.203 | 324 | 289 |
| switch-b2 | ether1 | 7.704 | 28.204 | 320 | 282 |
| switch-b2 | ether2 | 7.704 | 28.204 | 54 | 51 |
| switch-b2 | ether3 | 7.704 | 28.204 | 210 | 374 |
| switch-b2 | ether4 | 7.704 | 28.204 | 373 | 211 |
| switch-b2 | host1 | 7.704 | 28.204 | 373 | 211 |
| switch-b2 | inter-pair | 7.704 | 28.204 | 210 | 374 |
| switch-b2 | mgmt | 7.704 | 28.204 | 320 | 282 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.203 | 53.703 | 502 | 411 |
| switch-a2 | ether2 | 28.203 | 53.703 | 73 | 107 |
| switch-a2 | ether3 | 28.203 | 53.703 | 286 | 279 |
| switch-a2 | ether4 | 28.203 | 53.703 | 284 | 284 |
| switch-a2 | bridge | 28.203 | 53.703 | 4 | 0 |
| switch-a2 | host2 | 28.203 | 53.703 | 284 | 284 |
| switch-a2 | inter-pair | 28.203 | 53.703 | 286 | 279 |
| switch-a2 | mgmt | 28.203 | 53.703 | 502 | 411 |
| switch-b1 | ether1 | 28.203 | 53.703 | 502 | 408 |
| switch-b1 | ether2 | 28.203 | 53.703 | 75 | 75 |
| switch-b1 | ether3 | 28.203 | 53.703 | 554 | 537 |
| switch-b1 | ether4 | 28.203 | 53.703 | 541 | 552 |
| switch-b1 | host1 | 28.203 | 53.703 | 541 | 552 |
| switch-b1 | inter-pair | 28.203 | 53.703 | 554 | 537 |
| switch-b1 | lo | 28.203 | 53.703 | 1 | 1 |
| switch-b1 | mgmt | 28.203 | 53.703 | 504 | 410 |
| switch-b2 | ether1 | 28.204 | 53.704 | 505 | 432 |
| switch-b2 | ether2 | 28.204 | 53.704 | 75 | 75 |
| switch-b2 | ether3 | 28.204 | 53.704 | 279 | 286 |
| switch-b2 | ether4 | 28.204 | 53.704 | 292 | 275 |
| switch-b2 | host1 | 28.204 | 53.704 | 292 | 275 |
| switch-b2 | inter-pair | 28.204 | 53.704 | 279 | 286 |
| switch-b2 | lo | 28.204 | 53.704 | 1 | 1 |
| switch-b2 | mgmt | 28.204 | 53.704 | 507 | 434 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.703 | 57.703 | 61 | 57 |
| switch-a2 | ether2 | 53.703 | 57.703 | 14 | 11 |
| switch-a2 | ether3 | 53.703 | 57.703 | 47 | 42 |
| switch-a2 | ether4 | 53.703 | 57.703 | 46 | 42 |
| switch-a2 | host2 | 53.703 | 57.703 | 46 | 42 |
| switch-a2 | inter-pair | 53.703 | 57.703 | 47 | 42 |
| switch-a2 | lo | 53.703 | 57.703 | 1 | 1 |
| switch-a2 | mgmt | 53.703 | 57.703 | 63 | 58 |
| switch-b1 | ether1 | 53.703 | 57.703 | 60 | 51 |
| switch-b1 | ether2 | 53.703 | 57.703 | 9 | 12 |
| switch-b1 | ether3 | 53.703 | 57.703 | 82 | 80 |
| switch-b1 | ether4 | 53.703 | 57.703 | 79 | 82 |
| switch-b1 | host1 | 53.703 | 57.703 | 79 | 82 |
| switch-b1 | inter-pair | 53.703 | 57.703 | 82 | 80 |
| switch-b1 | mgmt | 53.703 | 57.703 | 60 | 51 |
| switch-b2 | ether1 | 53.704 | 57.704 | 58 | 58 |
| switch-b2 | ether2 | 53.704 | 57.704 | 12 | 9 |
| switch-b2 | ether3 | 53.704 | 57.704 | 42 | 47 |
| switch-b2 | ether4 | 53.704 | 57.704 | 45 | 42 |
| switch-b2 | host1 | 53.704 | 57.704 | 45 | 42 |
| switch-b2 | inter-pair | 53.704 | 57.704 | 42 | 47 |
| switch-b2 | mgmt | 53.704 | 57.704 | 58 | 58 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 290 samples, 0 unreachable, longest interval 0.200435 s.
- host2 · 290 samples, 0 unreachable, longest interval 0.20069 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.095 | 3.907 | 82 | 82 |
| host1 | eth2 | -0.095 | 3.907 | 43 | 43 |
| host2 | eth1 | -0.095 | 3.906 | 82 | 82 |
| host2 | eth2 | -0.095 | 3.906 | 43 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.907 | 7.909 | 81 | 80 |
| host1 | eth2 | 3.907 | 7.909 | 41 | 41 |
| host2 | eth1 | 3.906 | 7.909 | 80 | 81 |
| host2 | eth2 | 3.906 | 7.909 | 41 | 41 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.909 | 28.519 | 419 | 56 |
| host1 | eth2 | 7.909 | 28.519 | 218 | 395 |
| host2 | eth1 | 7.909 | 28.519 | 45 | 11 |
| host2 | eth2 | 7.909 | 28.519 | 385 | 226 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.519 | 53.531 | 505 | 511 |
| host1 | eth2 | 28.519 | 53.531 | 265 | 267 |
| host2 | eth1 | 28.519 | 53.531 | 504 | 839 |
| host2 | eth2 | 28.519 | 53.531 | 266 | 270 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.531 | 57.533 | 81 | 79 |
| host1 | eth2 | 53.531 | 57.533 | 42 | 45 |
| host2 | eth1 | 53.531 | 57.533 | 80 | 80 |
| host2 | eth2 | 53.531 | 57.533 | 42 | 46 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.70656 to 59.2389 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.610 | test | freeze-a-primary started in lab two-pair-min-links-1 |
| -0.782 | state | lab state before the test, try 1: pass |
| -0.749 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.707 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.676 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.648 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.646 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.298 | state | check before the steps: pass |
| -0.298 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.298 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.298 | state | All four switches run with spanning tree off. pass |
| -0.298 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.298 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.298 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.298 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.298 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.298 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.298 | state | watching host bonds on host1, host2 |
| -0.297 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.297 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.296 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.296 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ba:a5:03 |
| -0.296 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ba:a5:03 |
| -0.295 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:43:2b:03 |
| -0.295 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:43:2b:03 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at host2:eth2 |
| -0.116 | capture | started at switch-a1:eth2 |
| -0.116 | capture | started at switch-b1:eth1 |
| -0.116 | capture | started at switch-b1:eth2 |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at switch-a1:eth1 |
| -0.065 | capture | started at switch-a2:eth1 |
| -0.065 | capture | started at switch-a2:eth2 |
| -0.065 | capture | started at switch-b2:eth1 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.023 | quiet window | clean |
| 4.024 | step | Baseline |
| 8.071 | state | Baseline pass |
| 8.071 | step | Pause the MLAG primary of pair A |
| 8.504 | guest pause | switch-a1: requesting a guest pause |
| 8.507 | host1-to-host2 | 195 pings lost at one ping every 100 ms, traffic stopped for 20.176 to 20.385 s, request absent at destination; lost requests seen at host1:eth1 195 of 195, host1:eth2 0 of 195, host2:eth1 162 of 195, host2:eth2 0 of 195, switch-a1:eth2 163 of 195, switch-a2:eth2 0 of 195, switch-b1:eth2 163 of 195, switch-b2:eth2 0 of 195 |
| 8.523 | host2-to-host1 | 194 pings lost at one ping every 100 ms, traffic stopped for 20.072 to 20.279 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 27 of 194, host1:eth2 166 of 194, host2:eth1 27 of 194, host2:eth2 167 of 194, switch-a1:eth2 27 of 194, switch-a2:eth2 166 of 194, switch-b1:eth2 27 of 194, switch-b2:eth2 166 of 194; lost replies seen at host1:eth1 193 of 194, host1:eth2 0 of 194, host2:eth1 162 of 194, host2:eth2 0 of 194, switch-a1:eth2 162 of 194, switch-a2:eth2 0 of 194, switch-b1:eth2 162 of 194, switch-b2:eth2 0 of 194 |
| 8.561 | guest pause | switch-a1: QEMU reported the guest paused |
| 11.311 | host2 eth1 | eligible yes → no; between 11.111 and 11.366 s |
| 14.513 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:ba:a5:03 → 00:00:00:00:00:00; between 14.312 and 14.567 s |
| 22.339 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.339 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.703 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.339 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.561 | step | Resume the same guest |
| 28.574 | guest pause | switch-a1: requesting guest resumption |
| 28.580 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.580 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.661 | guest pause | switch-a1: QEMU reported the guest running |
| 28.719 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:ba:a5:03; between 28.519 and 28.769 s |
| 29.703 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.664 | recovery | lab state after switch-a1 resumed: error |
| 37.676 | recovery | lab state after switch-a1 resumed: pass |
| 37.721 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.721 | step | Verify the original paths |
| 57.722 | state | MLAG-state sampling stopped |
| 57.722 | state | host-bond sampling stopped |
| 57.722 | steps | last step ended |
| 58.663 | state | check after the steps: pass |
| 58.663 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.663 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.663 | state | All four switches run with spanning tree off. pass |
| 58.663 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.663 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.663 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.663 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.663 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.663 | streams | measurement ended; captures wait for final replies |
| 59.182 | stopped | captures and streams stopped |
| 59.214 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.239 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.278 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.319 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.329 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
